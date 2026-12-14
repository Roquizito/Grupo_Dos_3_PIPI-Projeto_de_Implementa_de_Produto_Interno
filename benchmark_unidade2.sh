#!/usr/bin/env bash
# Benchmark da 2a unidade: >=35 repeticoes por configuracao.
# Uso: ./benchmark_unidade2.sh [N] [REPS] [NOME_MAQUINA]
# Ex.: ./benchmark_unidade2.sh 1024 35 Felipe
# Salva em Maquinas_2un/<NOME_MAQUINA>/resultados/
set -euo pipefail

N=${1:-1024}
REPS=${2:-35}
MAQUINA=${3:-$(hostname)}
OUT_DIR="Maquinas_2un/${MAQUINA}/resultados"
BIN_DIR="Maquinas_2un/${MAQUINA}/bin"
CSV="${OUT_DIR}/benchmark_unidade2_${N}.csv"
HOST=$(hostname)

mkdir -p "$OUT_DIR" "$BIN_DIR" "Maquinas_2un/${MAQUINA}/specs" "Maquinas_2un/${MAQUINA}/asm"

echo "maquina,host,variacao,dimensao,repeticao,tempo_io_s,tempo_comp_s,gflops" > "$CSV"

# Gera dados (uma vez) no formato binario do projeto
./gerar_matriz "$N" "$N" "matA_${N}.csv"
./gerar_matriz "$N" "$N" "matB_${N}.csv"
./csv2bin "matA_${N}.csv" "matA_${N}.bin"
./csv2bin "matB_${N}.csv" "matB_${N}.bin"

run_case() {
  local nome="$1"; shift
  local cmd=("$@")
  for r in $(seq 1 "$REPS"); do
    OUT=$("${cmd[@]}" "matA_${N}.bin" "matB_${N}.bin" "res_${nome}_${N}.bin")
    IO=$(echo "$OUT" | awk -F'|' '{print $1}' | awk '{print $2}')
    COMP=$(echo "$OUT" | awk -F'|' '{print $2}' | awk '{print $2}')
    GF=$(echo "$OUT" | awk -F'|' '{print $3}' | awk '{print $2}')
    echo "${MAQUINA},${HOST},${nome},${N},${r},${IO},${COMP},${GF}" >> "$CSV"
    echo "[$nome] rep $r/$REPS -> comp=${COMP}s gflops=${GF}"
  done
}

run_case "cache" ./matmul_cache
run_case "omp" env OMP_NUM_THREADS="${OMP_NUM_THREADS:-$(nproc 2>/dev/null || echo 4)}" ./matmul_omp

# MPI: requer pelo menos 3 processos. Ajuste HOSTS para 3 maquinas reais, ex.:
#   export HOSTS="host1,host2,host3"
# Sem HOSTS, roda 3 processos locais (valido para teste funcional; para o relatorio use 3 hospedeiros).
MPI_NP=${MPI_NP:-3}
if [ -n "${HOSTS:-}" ]; then
  run_case "mpi" mpirun --host "$HOSTS" -np "$MPI_NP" ./matmul_mpi
else
  MPIEXEC=${MPIEXEC:-mpiexec}
  run_case "mpi" "$MPIEXEC" -n "$MPI_NP" ./matmul_mpi
fi

echo "Concluido. CSV: $CSV"
