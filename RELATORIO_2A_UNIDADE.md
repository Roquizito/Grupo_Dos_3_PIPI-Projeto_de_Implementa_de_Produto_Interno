# Relatório — 2ª Unidade: Incrementos da Implementação do Produto Interno (Produto Matricial)

**Grupo:** Eduardo Estevam, Felipe Rezes, Roque Crisóstomo  
**Disciplina:** Computação Paralela e Distribuída — PIPI (Projeto de Implementação de Produto Interno)  
**Entrega:** 2ª Unidade  

---

## 1. Objetivo

Esta etapa estende o motor de multiplicação de matrizes densas da 1ª unidade ($C = A \times B$, valores `float` IEEE 754 em formato binário `uint64_t M, N` seguido de payload contíguo *row-major*) com três variações de otimização e paralelização:

1. **Cache-aware (*tiling/blocking*)** com tamanho de cache descoberto em tempo de compilação (`src/matmul_cache.c`).
2. **OpenMP** (paralelismo em memória compartilhada com justificativa das diretivas, `src/matmul_omp.c`).
3. **OpenMPI** (paralelismo em memória distribuída com $\ge 3$ processos/hospedeiros, `src/matmul_mpi.c`).

Para avaliação estatística, cada configuração foi executada com **$n = 35$ repetições**, reportando **média e intervalo de confiança de 95%** (distribuição *t* de Student).

---

## 2. Base Comum (Herdada da 1ª Unidade)

- **Layout de memória:** representação linear contígua *row-major* em precisão simples (`float`, 4 bytes).
- **Alinhamento:** `matmul_cache.c` e `matmul_omp.c` utilizam o wrapper `aligned_alloc64` (`posix_memalign(..., 64, ...)` em Linux e `_aligned_malloc(..., 64)` em Windows) para alinhamento de 64 bytes (linha de cache / AVX). Em `matmul_mpi.c`, os buffers locais e globais são alocados com `malloc`/`calloc`.
- **Ordem de laços base:** `i -> k -> j`, mantendo `A[i,k]` em registrador e percorrendo `B[k,j]` e `C[i,j]` sequencialmente em `j` (localidade espacial e auto-vetorização SIMD).
- **Compilação otimizada:** flags `-Wall -Wextra -std=c11 -O3 -march=native -ffast-math -funroll-loops` (acrescentando `-fopenmp` na versão OpenMP e `mpicc` na versão OpenMPI).
- **Medição e saída padronizada:**
  - `clock_gettime(CLOCK_MONOTONIC)` em `matmul_cache.c` e `matmul_omp.c`; `MPI_Wtime()` em `matmul_mpi.c`.
  - Vazão: $\text{GFLOPS} = \frac{2 \cdot M \cdot K \cdot N}{\text{TEMPO\_COMP} \cdot 10^9}$.
  - Saída em `stdout`: `TEMPO_IO: %.6f | TEMPO_COMP: %.6f | GFLOPS: %.4f`.

---

## 3. Variação 1 — Cache-aware (Tamanho de Cache em Tempo de Compilação)

### 3.1 Descoberta da Cache em Tempo de Compilação

O `Makefile` consulta a hierarquia de cache do processador alvo durante a compilação via `getconf`:

```make
L1D_BYTES := $(shell getconf LEVEL1_DCACHE_SIZE 2>/dev/null)
L2_BYTES  := $(shell getconf LEVEL2_CACHE_SIZE 2>/dev/null)
L3_BYTES  := $(shell getconf LEVEL3_CACHE_SIZE 2>/dev/null)
LINE_BYTES:= $(shell getconf LEVEL1_DCACHE_LINESIZE 2>/dev/null)
```

Quando presentes, esses valores são injetados como macros de pré-processamento (`-DL1D_CACHE_BYTES=...`, `-DL2_CACHE_BYTES=...`, `-DL3_CACHE_BYTES=...`, `-DCACHE_LINE_BYTES=...`). Caso algum valor não esteja disponível no ambiente, `src/matmul_cache.c` aplica *fallbacks* conservadores (`L1D=32 KiB`, `L2=256 KiB`, `L3=8 MiB`, `LINE=64 B`). Ao compilar `make matmul_cache`, o `Makefile` imprime exatamente as macros injetadas (`Cache defs: ...`).

### 3.2 Estratégia de *Blocking / Tiling*

Na multiplicação `i-k-j` sem bloqueio, cada linha de `A` percorre a matriz `B` inteira (`K × N × 4` bytes). Quando `B` (ou o conjunto `A + B + C`) excede a capacidade da cache, ocorrem *cache misses* repetitivos em `B` e `C`.

Em `src/matmul_cache.c`, o algoritmo aplica *tiling* tridimensional (`ii`, `kk`, `jj`) com tamanho de bloco quadrado `BI = BJ = BK = escolher_bloco(L2_CACHE_BYTES)`:

- **Heurística de `escolher_bloco`:** escolhe o maior múltiplo de 16 (no intervalo `[16, 1024]`) tal que **3 subpainéis `b × b` de `float`** (trechos ativos de `A`, `B` e `C`) caibam em até **75% da cache L2** (`3 * b * b * sizeof(float) <= 0.75 * L2_CACHE_BYTES`), deixando 25% de folga para conflitos de associatividade, TLB e demais dados.
- **Blocos derivados nas três máquinas:**
  - **Felipe** (`L2 = 1 MiB` = `1.048.576 B`): alvo = `786.432 B` → **`b = 256`**.
  - **Eduardo** (`L2 = 512 KiB` = `524.288 B`): alvo = `393.216 B` → **`b = 176`**.
  - **Roque** (`L2 = 2 MiB` = `2.097.152 B` reportado pelo cluster E-core na compilação): alvo = `1.572.864 B` → **`b = 352`** *(em um P-core da mesma CPU híbrida, `L2 = 1,25 MiB` resultaria em `b = 272`)*.
- **Laço interno:** preserva a ordem `i -> k -> j` com `float * restrict c_row` e `const float * restrict b_row`, habilitando auto-vetorização AVX2/FMA (`vfmadd213ps` em registradores `ymm`) sem *aliasing*.

---

## 4. Variação 2 — OpenMP

### 4.1 Diretivas Utilizadas e Justificativa

Trecho computacional de `src/matmul_omp.c`:

```c
#pragma omp parallel for schedule(static) default(none) shared(A,B,C,M,K,N)
for (uint64_t i = 0; i < M; i++) {
    for (uint64_t k = 0; k < K; k++) {
        float a_ik = A[i * K + k];
        float * restrict c_row = &C[i * N];
        const float * restrict b_row = &B[k * N];
        #pragma omp simd
        for (uint64_t j = 0; j < N; j++) {
            c_row[j] += a_ik * b_row[j];
        }
    }
}
```

| Diretiva / Cláusula | Justificativa técnica |
|---|---|
| `parallel for` | Cria a equipe de threads uma única vez e distribui as iterações do laço externo `i` entre elas em uma construção combinada, reduzindo o overhead de sincronização. |
| `schedule(static)` | Cada linha `i` executa exatamente o mesmo volume de trabalho (`K × N` operações FMA). O particionamento estático em blocos contíguos minimiza o overhead de escalonamento e favorece localidade espacial em `A` e `C`. |
| `default(none)` | Exige declaração explícita do escopo de compartilhamento de todas as variáveis, prevenindo *data races* acidentais. |
| `shared(A,B,C,M,K,N)` | `A`, `B`, `M`, `K` e `N` são somente leitura; `C` recebe escrita disjunta por linha (`C[i,*]` pertence exclusivamente à thread dona da iteração `i`), dispensando travas ou operações atômicas. |
| Privacidade implícita | Os índices `i`, `k`, `j` e as variáveis locais `a_ik`, `c_row`, `b_row` são privados por thread/iteração. |
| `#pragma omp simd` | Sinaliza explicitamente independência entre iterações de `j` (acesso contíguo em `b_row` e `c_row`), reforçando a vetorização SIMD junto com `restrict` e `-march=native`. |

**Por que paralelizar apenas `i`:** paralelizar `k` causaria condição de corrida nas acumulações em `C[i,j]` (exigindo `atomic` ou buffers de redução); paralelizar `j` geraria granularidade fina demais e competiria com a vetorização SIMD. O número de threads é controlado por `OMP_NUM_THREADS` (o script `benchmark_unidade2.sh` usa `nproc` por padrão).

---

## 5. Variação 3 — OpenMPI

### 5.1 Modelo de Paralelização

Implementado em `src/matmul_mpi.c`, exigindo explicitamente `world >= 3` processos (`MPI_Comm_size`):

1. **Entrada (rank 0):** lê `A` e `B` em disco (contabilizado em `TEMPO_IO`) e aloca `C`.
2. **Difusão de dimensões:** `MPI_Bcast` envia `(M, K, N)` para todos os ranks.
3. **Particionamento por faixas de linhas:** `calcular_faixas` distribui `M` linhas entre `world` processos com diferença máxima de 1 linha (`M % world` linhas extras para os primeiros ranks).
4. **Distribuição de dados:** `MPI_Bcast` envia a matriz `B` completa para todos os ranks e `MPI_Scatterv` envia a faixa de linhas `A_local` de cada rank.
5. **Computação local:** após `MPI_Barrier`, cada rank calcula `C_local = A_local × B` com laço `i -> k -> j` (sem *tiling*).
6. **Coleta e escrita:** `MPI_Reduce(..., MPI_MAX, 0, ...)` obtém o maior tempo computacional local entre os ranks; `MPI_Gatherv` reúne `C_local` em `C` no rank 0, que grava o resultado em disco (somado ao `TEMPO_IO`).

### 5.2 Observações Metodológicas do Código Atual

- **Escopo de `TEMPO_COMP` no MPI:** em `src/matmul_mpi.c`, `t_comp_inicio = MPI_Wtime()` ocorre **após** `MPI_Bcast`, `MPI_Scatterv` e `MPI_Barrier`, e encerra **antes** de `MPI_Gatherv`. Assim, `TEMPO_COMP` mede estritamente o gargalo computacional local (`MPI_MAX` entre ranks), **sem incluir o tempo das comunicações coletivas**. Esse detalhe é fundamental para interpretar corretamente os resultados (especialmente em matrizes pequenas, como `N = 128`).
- **Execução local vs. 3 hospedeiros distintos:** nos testes coletados até o momento pelas máquinas individuais do grupo, o benchmark rodou `mpiexec -n 3 ./matmul_mpi` em **3 processos locais** (sem `HOSTS` definido). Para atender integralmente à exigência de **pelo menos 3 hospedeiros (ou VMs)** da especificação, o script `benchmark_unidade2.sh` suporta execução distribuída via:
  ```bash
  HOSTS="host1,host2,host3" MPI_NP=3 ./rodar_teste_2un.sh <NomeMaquina> <N> 35
  ```
  *(Em OpenMPI multi-nó, recomenda-se ainda `--map-by ppr:1:node` para garantir 1 processo por hospedeiro e diretório compartilhado/replicado com os binários e arquivos `.bin`.)*

---

## 6. Metodologia Estatística ($n = 35$ Repetições)

Para cada máquina e variação (`cache`, `omp`, `mpi`), o script `benchmark_unidade2.sh` executa **$n = 35$ repetições** consecutivas com as mesmas matrizes geradas previamente. O script `analisar_benchmark.py` calcula:

- **Média amostral:** $\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i$
- **Desvio padrão amostral:** $s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$
- **Intervalo de confiança de 95% (*t* de Student bicaudal):** $\bar{x} \pm t_{0.975,\,n-1} \cdot \frac{s}{\sqrt{n}}$

Para $n = 35$ ($\text{df} = 34$), utiliza-se $t_{0.975,\,34} = 2{,}032$.

---

## 7. Caracterização das Máquinas e Resultados Experimentais

### 7.1 Especificações de Hardware e Ambiente

| Máquina (Integrante) | CPU | Núcleos / Threads | Caches (`getconf` na compilação) | Bloco `b` (`matmul_cache`) | RAM | Compilador / Ambiente (2ª Un.) | Dimensão `N` testada |
|---|---|---:|---|---:|---|---|---:|
| **Felipe** (`DESKTOP-C7E3OJJ`) | AMD Ryzen 5 8600G (Zen 4, AVX2/FMA/AVX-512)* | 6 / 12 | L1d: 32 KiB · L2: 1 MiB · L3: 16 MiB · Linha: 64 B | 256 | 6,6 GiB (WSL)* | GCC 16.2.0 (MSYS2) + Microsoft MPI | `128` |
| **Eduardo** (`DESKTOP-AA9UDE9`) | AMD Ryzen 5 3500U (Zen+, AVX2/FMA) | 4 / 8 | L1d: 32 KiB · L2: 512 KiB · L3: 4 MiB · Linha: 64 B | 176 | 2,8 GiB (WSL2) | GCC 15.2.0 (Ubuntu / WSL2) + OpenMPI | `1024` |
| **Roque** (`Roque`) | Intel Core i7-13620H (híbrido: 6 P-cores + 4 E-cores, AVX2/FMA) | 10 / 16 | L1d: 32 KiB (48 KiB P-core) · L2: 2 MiB (1,25 MiB P-core) · L3: 24 MiB · Linha: 64 B | 352 | 15 GiB | GCC 13.3.0 (Ubuntu 24.04 Linux nativo) + OpenMPI 4.1.6 | `2048` |

*\*Nota: na coleta da 2ª unidade do Felipe via MSYS2, `lscpu` e `free` não estavam disponíveis; o modelo exato de CPU (`AMD Ryzen 5 8600G`) e RAM foram confirmados pelas especificações da mesma máquina registradas na 1ª unidade (`maquinas/Felipe/specs/`).*

---

### 7.2 Tabela Consolidada de Resultados ($n = 35$, IC 95%)

Dados extraídos diretamente de `Maquinas_2un/Felipe/resultados/resumo_128.md`, `Maquinas_2un/Eduardo/resultados/resumo_1024.md` e `Maquinas_2un/Roque/resultados/resumo_2048.md`:

| Máquina | Variação | N | n | Tempo comp. médio (s) | IC95 ± (s) | GFLOPS médio | IC95 ± | Tempo IO médio (s) | Speedup vs. `cache` |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **Felipe** (`DESKTOP-C7E3OJJ`) | `cache` | 128 | 35 | 0,000107 | 0,000008 | 40,3829 | 1,8454 | 0,000711 | 1,00× |
| **Felipe** (`DESKTOP-C7E3OJJ`) | `omp` (12 threads) | 128 | 35 | 0,000867 | 0,000042 | 4,9167 | 0,2045 | 0,000758 | 0,12× |
| **Felipe** (`DESKTOP-C7E3OJJ`) | `mpi` (3 proc. locais) | 128 | 35 | 0,000053 | 0,000006 | 82,4373 | 4,7719 | 0,000864 | 2,02× |
| **Eduardo** | `cache` | 1024 | 35 | 0,160360 | 0,002886 | 13,4253 | 0,2281 | 0,013757 | 1,00× |
| **Eduardo** | `omp` (8 threads) | 1024 | 35 | 0,076209 | 0,004475 | 28,8114 | 1,3564 | 0,015581 | 2,10× |
| **Eduardo** | `mpi` (3 proc. locais) | 1024 | 35 | 0,236152 | 0,014560 | 9,3520 | 0,5269 | 0,011816 | 0,68× |
| **Roque** | `cache` | 2048 | 35 | 0,517683 | 0,002176 | 33,1909 | 0,1385 | 0,023516 | 1,00× |
| **Roque** | `omp` (16 threads) | 2048 | 35 | 0,097593 | 0,003037 | 177,3258 | 5,0809 | 0,022750 | 5,30× |
| **Roque** | `mpi` (3 proc. locais) | 2048 | 35 | 0,601019 | 0,004235 | 28,5956 | 0,1906 | 0,019781 | 0,86× |

*(Referência adicional na máquina do Roque para `N = 2048`: `matmul_fast` sequencial sem tiling executou em `0,662115 s` / `25,9469 GFLOPS`, evidenciando ganho de **+27,9%** do `matmul_cache` sobre o laço simples vetorizado. A verificação numérica entre as matrizes de saída `res_cache_2048.bin`, `res_omp_2048.bin` e `res_mpi_2048.bin` acusou diferença máxima igual a `0.000000e+00`.)*

---

### 7.3 Análise Comparativa do Comportamento das Três Variações

Os testes nas três máquinas cobriram **três regimes distintos de escala de problema** (`N = 128`, `1024` e `2048`), permitindo observar com clareza a transição entre regimes limitados por overhead de paralelização, capacidade de cache L3 e largura de banda de memória RAM.

#### 1) Regime de matriz muito pequena — Felipe (`N = 128`, 3 matrizes = `192 KiB`)
- **Tamanho vs. cache:** todas as matrizes cabem folgadamente na L2 (`1 MiB`) e até em um único bloco do *tiling* (`b = 256 > 128`). O tempo de computação é da ordem de **53 a 107 µs**, menor inclusive que o `TEMPO_IO` (`~711–864 µs`).
- **Colapso do OpenMP (`4,92 GFLOPS`, slowdown de 8,1× vs. `cache`):** para um cálculo de `107 µs`, o custo de acordar, sincronizar e encerrar 12 threads no OpenMP (`~760 µs` adicionais) domina completamente o tempo de execução.
- **Aparente ganho do MPI (`82,44 GFLOPS`, speedup 2,02× vs. `cache`):** como `TEMPO_COMP` em `matmul_mpi.c` é medido apenas entre `MPI_Barrier` e `MPI_Reduce` (excluindo `Bcast`, `Scatterv` e `Gatherv`), os 3 processos já estavam prontos e cada um calculou apenas ~43 linhas de `128×128` diretamente em L1/L2, sem sofrer overhead de criação de threads dentro da janela medida nem contenção de L3.

#### 2) Regime intermediário — Eduardo (`N = 1024`, 3 matrizes = `12 MiB` = 3× L3 de `4 MiB`)
- **Cache-aware (`13,43 ± 0,23 GFLOPS`):** com bloco `b = 176` derivado da L2 de `512 KiB`, o algoritmo mantém execução muito estável (`IC95 = ±1,7%`), mitigando os *misses* na L3 pequena de `4 MiB`.
- **OpenMP (`28,81 ± 1,36 GFLOPS`, speedup 2,10× vs. `cache`):** com trabalho computacional suficiente (`~76 ms`), o paralelismo com 8 threads (4 núcleos físicos Ryzen 5 3500U) supera com folga o overhead de threads. A eficiência abaixo de 4× decorre da L3 restrita (`4 MiB` — igual ao tamanho de apenas uma matriz `B`) e da largura de banda compartilhada em notebook/WSL2.
- **MPI local (`9,35 ± 0,53 GFLOPS`, 0,68× do `cache`):** 3 processos locais sem *tiling* mantêm **3 cópias privadas de `B` (`12 MiB`)**, triplicando a pressão sobre a L3 compartilhada de `4 MiB` e causando intenso tráfego com a RAM, além de maior variabilidade (`IC95 ±6,2%` no tempo).

#### 3) Regime grande — Roque (`N = 2048`, 3 matrizes = `48 MiB` = 2× L3 de `24 MiB`)
- **Cache-aware (`33,19 ± 0,14 GFLOPS`, `IC95 = ±0,42%`):** superou o `matmul_fast` sequencial sem *tiling* (`25,95 GFLOPS`) em **+27,9% (1,28×)**, comprovando na prática o benefício da localidade temporal quando `A + B + C` (`48 MiB`) excede a L3 (`24 MiB`).
- **OpenMP (`177,33 ± 5,08 GFLOPS`, speedup 5,30× vs. `cache` e 6,78× vs. `matmul_fast`):** atingiu picos de `210,8 GFLOPS`. Diferentemente do MPI local, todas as 16 threads compartilham **uma única instância de `B` (`16 MiB`)**, que **cabe integralmente na L3 de `24 MiB`**, permitindo que as unidades AVX2/FMA trabalhem em alta taxa. A dispersão maior (`IC95 ±2,9%`, com picos entre `0,081 s` e `0,128 s`) explica-se pela arquitetura híbrida (6 P-cores + 4 E-cores sob `schedule(static)`, onde P-cores esperam E-cores na barreira implícita) somada à modulação dinâmica de frequência (*turbo/thermal throttling*) em carga vetorial sustentada.
- **MPI local (`28,60 ± 0,19 GFLOPS`, 0,86× do `cache`):** mesmo executando com 3 processos paralelos e instruções AVX2/FMA (`vfmadd213ps` confirmadas via `objdump`), o MPI ficou mais lento que o `cache` single-thread. A causa é arquitetural: 3 processos no mesmo hospedeiro replicam `B` três vezes na memória (`3 × 16 MiB = 48 MiB`), estourando a L3 compartilhada (`24 MiB`) e forçando leitura contínua de `B` diretamente da RAM (~`32,8 GiB` trafegados em `0,60 s` ≈ `55 GB/s`, atingindo o teto de banda de memória). Em **3 hospedeiros físicos/VMs separados**, cada nó teria sua própria L3 e canal de RAM dedicados, eliminando esse conflito local em troca do custo de rede nas operações coletivas.

#### 4) Síntese das Lições Experimentais
- **Escala importa:** abaixo de ~`N = 256`, o overhead de paralelismo (OpenMP) destrói o desempenho; a partir de `N >= 1024`, o OpenMP domina em memória compartilhada.
- **Cache-aware é previsível e eficiente em single-thread:** apresentou o menor intervalo de confiança relativo em todas as máquinas grandes (`±0,42%` no Roque e `±1,7%` no Eduardo) e ganho de `+27,9%` sobre `matmul_fast` em `N = 2048`.
- **Memória compartilhada vs. distribuída no mesmo nó:** MPI em múltiplos processos no mesmo hospedeiro sofre penalidade dupla quando há replicação de `B` sem *tiling* (estouro de L3 compartilhada + saturação de banda de RAM), reforçando por que o modelo distribuído só expressa seu potencial real quando executado em hospedeiros independentes com memória e cache próprias.

---

## 8. Uso de Inteligência Artificial Generativa (IAG) e Metodologia

Em conformidade com a orientação da disciplina, o grupo utilizou ferramentas de Inteligência Artificial Generativa (IAG) como apoio ao desenvolvimento, automação experimental e análise crítica:

- **Ferramentas utilizadas:** assistentes baseados em LLM integrados ao fluxo de desenvolvimento (Google Antigravity / Gemini e assistentes de codificação no terminal/IDE).
- **Metodologia empregada:**
  1. **Geração e revisão de código:** apoio na estruturação inicial das variações `matmul_cache.c`, `matmul_omp.c` e `matmul_mpi.c`, verificação de alinhamento de memória, cláusulas OpenMP (`default(none)`, `schedule(static)`, `simd`) e auditoria de conformidade frente ao roteiro da 2ª unidade (`Unidade_2e3.pdf`).
  2. **Automação de execução e análise estatística:** criação e validação dos scripts `rodar_teste_2un.sh`, `benchmark_unidade2.sh`, `coletar_specs.sh` e `analisar_benchmark.py` (cálculo automatizado de média, desvio padrão e IC 95% via distribuição *t* de Student com $n = 35$).
  3. **Verificação experimental e interpretação:** inspeção de *assembly* (`objdump` confirmando vetorização AVX2/FMA `vfmadd213ps`), conferência numérica bit-a-bit das matrizes geradas nas 3 variações e correlação quantitativa dos resultados com a hierarquia de cache (L2/L3), arquitetura híbrida (P-cores/E-cores) e largura de banda de memória.
- **Validação humana:** todos os códigos foram compilados e executados diretamente nas máquinas dos integrantes do grupo, com revisão manual dos resultados, métricas e limitações reportadas.

---

## 9. Reprodutibilidade e Estrutura de Artefatos

A estrutura de artefatos por máquina segue o padrão `Maquinas_2un/<NomeMaquina>/`:

```text
Maquinas_2un/
├── Eduardo/   # N=1024, 35 reps (specs/, asm/, resultados/)
├── Felipe/    # N=128,  35 reps (specs/, asm/, resultados/)
└── Roque/     # N=2048, 35 reps (specs/, asm/, resultados/)
```

### Comandos para Reproduzir em Ambiente Linux

```bash
# 1. Instalar dependências (Ubuntu/Debian)
sudo apt update && sudo apt install -y build-essential openmpi-bin libopenmpi-dev python3

# 2. Rodar fluxo completo (compilação, specs, assembly, 35 repetições e resumo IC95)
./rodar_teste_2un.sh <NomeMaquina> 2048 35

# 3. Execução distribuída OpenMPI em 3 hospedeiros/VMs reais
HOSTS="host1,host2,host3" MPI_NP=3 ./rodar_teste_2un.sh <NomeMaquina> 2048 35

# 4. Gerar resumo estatístico consolidado das três máquinas
python3 analisar_benchmark.py Maquinas_2un/*/resultados/benchmark_unidade2_*.csv --out resumo_geral.md
```

### Pontos em Aberto / Próximos Passos Recomendados para Entrega Final
1. **Execução OpenMPI em 3 hospedeiros distintos (ou 3 VMs Linux)** para substituir os testes locais de 3 processos e registrar o impacto real da comunicação em rede.
2. **Padronização da dimensão `N` (ex.: `1024` ou `2048`)** entre todas as máquinas (e execução do Felipe em ambiente Linux/WSL) caso o grupo deseje comparação direta no mesmo `N`.
3. **Medição separada do tempo de comunicação em `matmul_mpi.c`** (`Bcast` + `Scatterv` + `Gatherv`) para quantificar explicitamente o custo de rede frente ao cálculo local no cenário multi-host.
