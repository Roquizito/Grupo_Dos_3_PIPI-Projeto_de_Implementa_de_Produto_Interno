# Máquinas — 2ª Unidade

Estrutura de artefatos por máquina (seguindo o padrão da pasta `maquinas/` da 1ª unidade):

```text
Maquinas_2un/
  <NomeDaMaquina>/
    specs/       # cpu_info.txt, ram_info.txt, gcc_info.txt, cache_info.txt
    asm/         # asm_cache.s, asm_omp.s
    resultados/  # benchmark_unidade2_<N>.csv e resumo_<N>.md (média + IC95, 35 reps)
    bin/         # gerado localmente pelo script (ignorado no Git via .gitignore)
```

## Execuções Registradas

- **Felipe** (`Maquinas_2un/Felipe/`): `N = 128`, 35 repetições (`resumo_128.md`)
- **Eduardo** (`Maquinas_2un/Eduardo/`): `N = 1024`, 35 repetições (`resumo_1024.md`)
- **Roque** (`Maquinas_2un/Roque/`): `N = 2048`, 35 repetições (`resumo_2048.md`)

## Como Rodar (Ambiente Linux — Padrão Obrigatório)

Pré-requisitos em Ubuntu/Debian:

```bash
sudo apt update && sudo apt install -y build-essential openmpi-bin libopenmpi-dev python3
```

Execução local completa:

```bash
./rodar_teste_2un.sh <NomeDaMaquina> 2048 35
```

- `N` = dimensão da matriz quadrada (ex.: `1024`, `2048`, `4000`).
- `REPS` = número de repetições (usar **`>= 35`** para média e IC 95% no relatório).
- Para OpenMPI em **3 hospedeiros reais (ou 3 VMs Linux)**:
  ```bash
  export HOSTS="host1,host2,host3"
  export MPI_NP=3
  ./rodar_teste_2un.sh <NomeDaMaquina> 2048 35
  ```
- *(Opcional — compatibilidade MSYS2/Windows com Microsoft MPI, caso usado em testes auxiliares)*:
  ```bash
  export PATH=/ucrt64/bin:/usr/bin:$PATH
  export MPIEXEC="/c/Program Files/Microsoft MPI/Bin/mpiexec.exe"
  ./rodar_teste_2un.sh <NomeDaMaquina> 1024 35
  ```

O script `rodar_teste_2un.sh` compila os alvos, copia os binários para `bin/` (local), coleta `specs/`, gera o *disassembly* em `asm/`, executa as repetições e salva o CSV e o resumo estatístico (média e IC 95% *t* de Student) em `resultados/`.

Para consolidar os resultados de todas as máquinas em uma única tabela:

```bash
python3 analisar_benchmark.py Maquinas_2un/*/resultados/benchmark_unidade2_*.csv
```
