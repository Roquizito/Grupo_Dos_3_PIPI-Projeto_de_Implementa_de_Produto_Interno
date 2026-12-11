#!/usr/bin/env bash
# Prepara estrutura da 2a unidade para uma maquina e roda benchmarks.
# Uso:
#   ./rodar_teste_2un.sh <NomeMaquina> [N] [REPS]
# Ex.:
#   ./rodar_teste_2un.sh Felipe 1024 35
#   MPIEXEC="/c/Program Files/Microsoft MPI/Bin/mpiexec.exe" ./rodar_teste_2un.sh Felipe 256 35
set -euo pipefail

MAQUINA=${1:-$(hostname)}
N=${2:-1024}
REPS=${3:-35}
DEST="Maquinas_2un/${MAQUINA}"

mkdir -p "$DEST/bin" "$DEST/specs" "$DEST/asm" "$DEST/resultados"

echo "=== Compilando ==="
make all
make unidade2
make gerar_matriz

echo "=== Copiando binarios ==="
cp -f matmul_base* matmul_o2* matmul_o3* matmul_fast* matmul_cache* matmul_omp* matmul_mpi* csv2bin* bin2csv* gerar_matriz* "$DEST/bin/" 2>/dev/null || true

echo "=== Coletando specs ==="
(lscpu > "$DEST/specs/cpu_info.txt") 2>/dev/null || echo "lscpu nao disponivel" > "$DEST/specs/cpu_info.txt"
(lscpu -C >> "$DEST/specs/cpu_info.txt") 2>/dev/null || true
(wmic ComputerSystem get TotalPhysicalMemory /value > "$DEST/specs/ram_info.txt") 2>/dev/null || (free -h > "$DEST/specs/ram_info.txt" 2>/dev/null || echo NA > "$DEST/specs/ram_info.txt")
(gcc --version > "$DEST/specs/gcc_info.txt") 2>/dev/null || true
{
  echo "=== getconf cache ==="
  echo "LEVEL1_DCACHE_SIZE=$(getconf LEVEL1_DCACHE_SIZE 2>/dev/null || echo NA)"
  echo "LEVEL2_CACHE_SIZE=$(getconf LEVEL2_CACHE_SIZE 2>/dev/null || echo NA)"
  echo "LEVEL3_CACHE_SIZE=$(getconf LEVEL3_CACHE_SIZE 2>/dev/null || echo NA)"
  echo "LEVEL1_DCACHE_LINESIZE=$(getconf LEVEL1_DCACHE_LINESIZE 2>/dev/null || echo NA)"
  echo "=== cpu ==="
  echo "NPROC=$(nproc 2>/dev/null || echo NA)"
  echo "HOSTNAME=$(hostname 2>/dev/null || echo NA)"
  echo "DATE=$(date -Iseconds 2>/dev/null || echo NA)"
} > "$DEST/specs/cache_info.txt"

echo "=== Gerando assembly ==="
(objdump -d -M intel -S matmul_cache* > "$DEST/asm/asm_cache.s") 2>/dev/null || true
(objdump -d -M intel -S matmul_omp* > "$DEST/asm/asm_omp.s") 2>/dev/null || true

echo "=== Rodando benchmark N=$N REPS=$REPS ==="
./benchmark_unidade2.sh "$N" "$REPS" "$MAQUINA"

echo "=== Resumo estatistico (IC95) ==="
PY=${PYTHON:-python3}
if ! command -v "$PY" >/dev/null 2>&1; then
  PY=/c/Users/Usuario/AppData/Local/Programs/Python/Python312/python.exe
fi
"$PY" analisar_benchmark.py "$DEST/resultados/benchmark_unidade2_${N}.csv" --out "$DEST/resultados/resumo_${N}.md" || true

echo "=== Pronto. Saida em $DEST ==="
