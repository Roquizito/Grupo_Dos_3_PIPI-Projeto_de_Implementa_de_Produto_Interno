CC = gcc
MPICC ?= mpicc
CFLAGS = -Wall -Wextra -std=c11

SRC_DIR = src

MATMUL_SRC = $(SRC_DIR)/matmul.c
CSV2BIN_SRC = $(SRC_DIR)/csv2bin.c
BIN2CSV_SRC = $(SRC_DIR)/bin2csv.c

UTILITIES = csv2bin bin2csv
MATMUL_TARGETS = matmul_base matmul_o2 matmul_o3 matmul_fast

# --- 2a Unidade: deteccao de cache em tempo de compilacao (Linux/getconf) ---
# O Makefile injeta os tamanhos como macros; o codigo usa fallbacks se ausentes.
L1D_BYTES := $(shell getconf LEVEL1_DCACHE_SIZE 2>/dev/null)
L2_BYTES  := $(shell getconf LEVEL2_CACHE_SIZE 2>/dev/null)
L3_BYTES  := $(shell getconf LEVEL3_CACHE_SIZE 2>/dev/null)
LINE_BYTES:= $(shell getconf LEVEL1_DCACHE_LINESIZE 2>/dev/null)

CACHE_DEFS :=
ifneq ($(L1D_BYTES),)
ifneq ($(L1D_BYTES),undefined)
CACHE_DEFS += -DL1D_CACHE_BYTES=$(L1D_BYTES)
endif
endif
ifneq ($(L2_BYTES),)
ifneq ($(L2_BYTES),undefined)
CACHE_DEFS += -DL2_CACHE_BYTES=$(L2_BYTES)
endif
endif
ifneq ($(L3_BYTES),)
ifneq ($(L3_BYTES),undefined)
CACHE_DEFS += -DL3_CACHE_BYTES=$(L3_BYTES)
endif
endif
ifneq ($(LINE_BYTES),)
ifneq ($(LINE_BYTES),undefined)
CACHE_DEFS += -DCACHE_LINE_BYTES=$(LINE_BYTES)
endif
endif

.PHONY: all clean specs asm unidade2 matmul_cache matmul_omp matmul_mpi

all: $(UTILITIES) $(MATMUL_TARGETS)

csv2bin: $(CSV2BIN_SRC)
	$(CC) $(CFLAGS) -O2 $< -o $@

bin2csv: $(BIN2CSV_SRC)
	$(CC) $(CFLAGS) -O2 $< -o $@

matmul_base: $(MATMUL_SRC)
	$(CC) $(CFLAGS) -O0 -g0 $< -o $@

matmul_o2: $(MATMUL_SRC)
	$(CC) $(CFLAGS) -O2 $< -o $@

matmul_o3: $(MATMUL_SRC)
	$(CC) $(CFLAGS) -O3 $< -o $@

matmul_fast: $(MATMUL_SRC)
	$(CC) $(CFLAGS) -O3 -march=native -ffast-math -funroll-loops $< -o $@

# 1) Variacao cache-aware: tiling com bloco derivado da cache do processador alvo
matmul_cache: $(SRC_DIR)/matmul_cache.c
	$(CC) $(CFLAGS) -O3 -march=native -ffast-math -funroll-loops $(CACHE_DEFS) $< -o $@
	@echo "Cache defs: $(CACHE_DEFS)"

# 2) Variacao OpenMP
matmul_omp: $(SRC_DIR)/matmul_omp.c
	$(CC) $(CFLAGS) -O3 -march=native -ffast-math -funroll-loops -fopenmp $< -o $@

# 3) Variacao OpenMPI (compilar com mpicc)
matmul_mpi: $(SRC_DIR)/matmul_mpi.c
	$(MPICC) $(CFLAGS) -O3 -march=native -ffast-math -funroll-loops $< -o $@

unidade2: $(UTILITIES) matmul_cache matmul_omp matmul_mpi

specs:
	@mkdir -p specs
	lscpu > specs/cpu_info.txt
	lscpu -C >> specs/cpu_info.txt
	free -h > specs/ram_info.txt
	$(CC) --version > specs/gcc_info.txt
	@echo "Especificações recolhidas com sucesso em specs/"

clean:
	rm -f $(UTILITIES) $(MATMUL_TARGETS) matmul_cache matmul_omp matmul_mpi *.bin *.csv
	rm -rf specs

gerar_matriz: $(SRC_DIR)/gerar_matriz.c
	$(CC) $(CFLAGS) -O2 $< -o $@

memcheck: matmul_base csv2bin
	@echo "Executando Valgrind para auditar fugas de memória..."
	valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes ./matmul_base matrizA.bin matrizB.bin matrizC_valgrind.bin
