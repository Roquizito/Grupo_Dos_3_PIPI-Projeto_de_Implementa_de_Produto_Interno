# Relatório — 2a Unidade: Incrementos de Produto Matricial

**Grupo:** Eduardo Estevam, Felipe Rezes, Roque Crisóstomo  
**Disciplina:** PIPI — Projeto de Implementação de Produto Interno  
**Entrega:** 2a Unidade

---

## 1. Objetivo

Esta etapa estende o produto matricial da 1a unidade (`C = A × B`, matrizes densas `float`, formato binário `M,N + dados row-major`) com três variações exigidas:

1. **Cache-aware (tiling/blocking)** com tamanho de cache descoberto em tempo de compilação.
2. **OpenMP** (paralelismo em memória compartilhada).
3. **OpenMPI** (paralelismo em memória distribuída, >= 3 hospedeiros).

Para avaliação estatística, cada configuração deve ser executada **>= 35 repetições**, reportando **média e intervalo de confiança de 95%** (distribuição *t* de Student).

---

## 2. Base comum (herdada da 1a unidade)

- Representação contígua *row-major*, alinhamento de 64 B (`posix_memalign`).
- Ordem de laços `i -> k -> j` (acumula `A[i,k]` sobre a linha inteira de `B` e `C`), favorecendo acesso sequencial.
- E/S binária fora da medição de cálculo; métrica de computação por `clock_gettime(CLOCK_MONOTONIC)` (ou `MPI_Wtime` no MPI).
- Saída padronizada: `TEMPO_IO: %.6f | TEMPO_COMP: %.6f | GFLOPS: %.4f`.
- GFLOPS = `(2*M*K*N) / (TEMPO_COMP * 1e9)`.

Arquivos: `src/matmul_cache.c`, `src/matmul_omp.c`, `src/matmul_mpi.c`.

---

## 3. Variação 1 — Cache-aware (tamanho de cache em tempo de compilação)

### 3.1 Descoberta da cache em tempo de compilação

O `Makefile` consulta o sistema alvo durante a compilação:

```make
L1D_BYTES := $(shell getconf LEVEL1_DCACHE_SIZE 2>/dev/null)
L2_BYTES  := $(shell getconf LEVEL2_CACHE_SIZE 2>/dev/null)
L3_BYTES  := $(shell getconf LEVEL3_CACHE_SIZE 2>/dev/null)
LINE_BYTES:= $(shell getconf LEVEL1_DCACHE_LINESIZE 2>/dev/null)
```

Esses valores são injetados como macros (`-DL2_CACHE_BYTES=...`). O código (`matmul_cache.c`) usa *fallbacks* conservadores caso a detecção não esteja disponível, mas no ambiente Linux alvo (onde `getconf` existe) o tamanho real da cache é conhecido **no momento da compilação** — atendendo ao requisito.

Ao compilar, o alvo imprime as macros detectadas:
```bash
make matmul_cache
# Cache defs: -DL1D_CACHE_BYTES=... -DL2_CACHE_BYTES=... -DL3_CACHE_BYTES=... -DCACHE_LINE_BYTES=...
```

### 3.2 Estratégia de blocking/tiling

A multiplicação ingênua `i-k-j` percorre linhas inteiras de `B` (tamanho `K*N*4` B) para cada linha de `A`. Para matrizes grandes, `B` não cabe na cache e cada acesso a `B[k,j]` gera misses repetidos.

A variação aplica **tiling** em três dimensões (`ii,kk,jj` com bloco `b`):

- O bloco `b` é calculado por `escolher_bloco(L2_CACHE_BYTES)`: escolhe o maior `b` (múltiplo de 16) tal que **3 blocos `b×b` de `float`** (painéis de A, B e C) ocupem ~75% da L2.
  - Justificativa: dentro do bloco, o subpainel de `B` é reutilizado para todas as linhas `i` do bloco (reuso temporal), e o subpainel de `C` permanece na cache enquanto `k` varia (reuso temporal de escrita/leitura). Os 25% restantes deixam folga para linha de cache, TLB e outros dados.
- Ordem interna preservada: `i -> k -> j`.
  - `a_ik` é escalar (registrador).
  - `c_row[j] += a_ik * b_row[j]` acessa `B` e `C` **sequencialmente** em `j` (bom para *prefetcher* e vetorização SIMD).
- `__restrict__` nos ponteiros de linha permite ao compilador vetorizar sem aliasing.

**Efeito esperado:** redução de *cache misses* (L2/L3) em relação ao laço simples quando `N*K*4` excede a cache; ganho maior em matrizes grandes (ex.: 2000/4000). Para matrizes pequenas que já cabem na cache, o ganho pode ser pequeno (overhead de laços extras).

---

## 4. Variação 2 — OpenMP

### 4.1 Diretivas utilizadas (e justificativa)

```c
#pragma omp parallel for schedule(static) default(none) shared(A,B,C,M,K,N)
for (uint64_t i = 0; i < M; i++) {
    for (uint64_t k = 0; k < K; k++) {
        float a_ik = A[i * K + k];
        float * __restrict__ c_row = &C[i * N];
        const float * __restrict__ b_row = &B[k * N];
        #pragma omp simd
        for (uint64_t j = 0; j < N; j++) {
            c_row[j] += a_ik * b_row[j];
        }
    }
}
```

| Diretiva/cláusula | Justificativa |
|---|---|
| `parallel for` | Cria a região paralela e distribui as iterações do laço `i` entre threads em uma única construção (baixo overhead). |
| `schedule(static)` | Cada iteração `i` executa exatamente `K*N` operações (carga uniforme). `static` divide em blocos contíguos iguais em tempo de compilação/entrada da região, com mínimo overhead de escalonamento e boa localidade. |
| `default(none)` | Obriga declarar explicitamente o escopo de cada variável, evitando *data races* acidentais por compartilhamento implícito. |
| `shared(A,B,C,M,K,N)` | `A` e `B` são somente leitura; `C` é escrita, mas cada thread escreve **linhas distintas** (`C[i,*]`), portanto não há corrida. Dimensões são somente leitura. |
| (privados implícitos) | `i`, `k`, `j`, `a_ik`, `c_row`, `b_row` são privados por iteração/thread (índices de laço e temporários). |
| `simd` (laço interno) | Informa ao compilador que as iterações de `j` são independentes (acessos contíguos, sem dependência), permitindo vetorização. |

**Por que paralelizar só `i` (não `k` nem `j`):** paralelizar `k` faria múltiplas threads acumularem no mesmo `C[i,j]` (condição de corrida), exigindo `atomic`/redução e destruindo o desempenho. Paralelizar `j` interno criaria paralelismo fino demais. `i` dá granularidade grossa, sem sincronização.

**Controle:** número de threads por `OMP_NUM_THREADS` (ex.: número de núcleos físicos da máquina).

**Efeito esperado:** speedup próximo ao nº de núcleos para matrizes grandes (computo domina); limitado por largura de banda de memória (kernel *memory-bound* para matrizes que não cabem em cache) e por overhead de criação de threads em matrizes pequenas.

---

## 5. Variação 3 — OpenMPI (>= 3 hospedeiros)

### 5.1 Modelo de paralelização

- **Topologia:** `p` processos (requisito: `p >= 3`), podendo estar em 3 hospedeiros/VMs distintos.
- **Decomposição de dados:** partição por **faixas de linhas** de `A` (e consequentemente de `C`). `B` é necessária por todos os ranks (produto completo `A_local x B`).
- **Comunicação (coletiva):**
  1. Rank 0 lê `A` e `B` do disco (binário).
  2. `MPI_Bcast` das dimensões `(M,K,N)`.
  3. `MPI_Bcast` da matriz `B` inteira para todos os ranks.
  4. `MPI_Scatterv` de faixas de linhas de `A` (`sendcounts/displs` tratam `M % p != 0`).
  5. Cada rank computa `C_local = A_local x B` localmente (ordem `i-k-j`).
  6. `MPI_Gatherv` reúne `C_local` no rank 0.
  7. Rank 0 escreve `C` em disco.

### 5.2 Medição

- `TEMPO_COMP` = `MPI_MAX` do tempo de computo local (o gargalo real do paralelo; todos esperam o mais lento).
- `TEMPO_IO` medido no rank 0 (leitura + escrita).
- Barreira (`MPI_Barrier`) antes do computo para alinhar o início da medição.

### 5.3 Justificativas e trade-offs

- **Faixas de linhas:** simples, balanceado (diferença de no máximo 1 linha entre ranks), sem dependência entre ranks durante o computo.
- **`Bcast` de B:** custo `O(K*N)` em comunicação; aceitável para tamanhos do trabalho. Para matrizes muito grandes, uma decomposição 2D (SUMMA) reduziria comunicação.
- **>= 3 hospedeiros:** demonstra distribuição real; o overhead de rede (latência/largura de banda) aparece no tempo total (principalmente no broadcast/scatter/gather), o que é um ponto importante de análise.
- **Limitação observável:** para N pequeno, comunicação domina e o speedup pode ser < 1 vs. versão local otimizada.

### 5.4 Como executar em 3 hospedeiros

```bash
# /etc/hosts ou hostfile com os 3 nós acessíveis por SSH
mpirun --host host1,host2,host3 -np 3 ./matmul_mpi matA.bin matB.bin out.bin
# ou
mpirun --hostfile hosts.txt -np 3 ./matmul_mpi matA.bin matB.bin out.bin
```

---

## 6. Metodologia estatística (>= 35 repetições)

Para cada configuração (variação × dimensão × máquina), executar **n >= 35** repetições.

- **Média:** $\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i$
- **Desvio padrão amostral:** $s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i-\bar{x})^2}$
- **IC 95% (t de Student, bicaudal):** $\bar{x} \pm t_{0.975,\,n-1} \cdot \frac{s}{\sqrt{n}}$

Para $n=35$ (df=34), $t_{0.975,34} \approx 2.032$.

O script `analisar_benchmark.py` calcula automaticamente média, desvio e IC95% a partir do CSV.

### Comandos

```bash
make unidade2
./benchmark_unidade2.sh 1024 35
python3 analisar_benchmark.py resultados_2a_unidade/benchmark_unidade2_1024.csv --out resultados_2a_unidade/resumo_1024.md
```

---

## 7. Resultados (preencher após execução)

> Executar em cada máquina/grupo de hospedeiros e colar as tabelas geradas por `analisar_benchmark.py`.

### 7.1 Máquina: <nome> (CPU / cache / RAM / GCC)

| Variação | N | n | Tempo comp. médio (s) | IC95 ± | GFLOPS médio | IC95 ± |
|---|---:|---:|---:|---:|---:|---:|
| cache | 1024 | 35 |  |  |  |  |
| omp   | 1024 | 35 |  |  |  |  |
| mpi (3 hosts) | 1024 | 35 |  |  |  |  |

*(Repetir para 2000/4000 e para cada máquina; incluir gráficos de barras com barra de erro = IC95.)*

### 7.2 Análise do comportamento (guia)

- **Cache vs. base/o3:** comparar GFLOPS e observar se o ganho cresce com N (maior pressão na cache). Relacionar com L2 detectada.
- **OMP vs. cache/sequencial:** calcular speedup = `T_seq / T_omp`; comparar com nº de threads. Verificar se a eficiência cai em N grande (memory bandwidth).
- **MPI vs. OMP:** MPI tem overhead de comunicação (Bcast/Scatter/Gatherv). Espera-se que compense apenas quando o computo por processo for grande o bastante; reportar tempo de computo vs. comunicação.
- **Variabilidade:** IC95 pequeno indica medições estáveis; IC95 grande sugere interferência (turbo boost, outros processos, rede no MPI). Fixar frequência/governador quando possível e isolar hospedeiros.

---

## 8. Reprodutibilidade

```bash
./coletar_specs.sh maquinas/<nome>/specs   # cpu/cache/ram/gcc
make unidade2
HOSTS="h1,h2,h3" MPI_NP=3 ./benchmark_unidade2.sh 1024 35
python3 analisar_benchmark.py resultados_2a_unidade/*.csv --out resultados_2a_unidade/resumo.md
```

Arquivos de saída: `resultados_2a_unidade/benchmark_unidade2_<N>.csv` e `resumo*.md`.
