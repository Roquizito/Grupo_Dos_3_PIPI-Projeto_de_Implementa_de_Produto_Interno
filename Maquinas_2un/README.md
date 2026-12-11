# Maquinas 2a Unidade

Estrutura por maquina (mesmo padrão da pasta `maquinas/` da 1a unidade):

```
Maquinas_2un/
  <NomeDaMaquina>/
    bin/         # executaveis gerados (matmul_cache/omp/mpi + base/o2/o3/fast + utilitarios)
    specs/       # cpu_info.txt, ram_info.txt, gcc_info.txt, cache_info.txt
    asm/         # asm_cache.s, asm_omp.s
    resultados/  # benchmark_unidade2_<N>.csv e resumo_<N>.md (media + IC95, 35 reps)
```

## Como rodar (cada usuario/maquina)

No Linux/WSL/MSYS2 (com gcc/make; para MPI: mpiexec/mpirun):

```bash
# Exemplo (Windows/MSYS2 com Microsoft MPI):
export PATH=/ucrt64/bin:/usr/bin:$PATH
export MPIEXEC="/c/Program Files/Microsoft MPI/Bin/mpiexec.exe"
./rodar_teste_2un.sh <NomeDaMaquina> 1024 35

# Exemplo (Linux):
./rodar_teste_2un.sh <NomeDaMaquina> 1024 35
```

- `N` = dimensão da matriz quadrada (ex.: 1024/2000/4000).
- `REPS` = repetições (usar **>= 35** para o relatório).
- Para MPI em **3 hospedeiros reais**:
  ```bash
  export HOSTS="host1,host2,host3"
  export MPI_NP=3
  ./rodar_teste_2un.sh <NomeDaMaquina> 1024 35
  ```

O script compila, copia os binários para `bin/`, coleta `specs/`, gera `asm/`, roda as 35 repetições e salva o CSV + resumo (média/IC95 t-Student) em `resultados/`.
