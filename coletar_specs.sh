#!/usr/bin/env bash
# Coleta especificacoes (inclui cache) para a 2a unidade.
set -euo pipefail
NOME=${1:-$(hostname)}
DEST="Maquinas_2un/${NOME}/specs"
mkdir -p "$DEST"

(lscpu > "$DEST/cpu_info.txt") 2>/dev/null || echo "lscpu nao disponivel" > "$DEST/cpu_info.txt"
(lscpu -C >> "$DEST/cpu_info.txt") 2>/dev/null || true
(wmic ComputerSystem get TotalPhysicalMemory /value > "$DEST/ram_info.txt") 2>/dev/null || (free -h > "$DEST/ram_info.txt" 2>/dev/null || echo NA > "$DEST/ram_info.txt")
(gcc --version > "$DEST/gcc_info.txt") 2>/dev/null || true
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
} > "$DEST/cache_info.txt"
echo "Specs salvas em $DEST"