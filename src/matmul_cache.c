#define _POSIX_C_SOURCE 200809L

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <time.h>
#ifdef _WIN32
#include <malloc.h>
#endif

static void *aligned_alloc64(size_t bytes) {
#ifdef _WIN32
    return _aligned_malloc(bytes, 64);
#else
    void *p = NULL;
    if (posix_memalign(&p, 64, bytes) != 0) return NULL;
    return p;
#endif
}
static void aligned_free64(void *p) {
#ifdef _WIN32
    _aligned_free(p);
#else
    free(p);
#endif
}

/*
 * Tamanhos de cache descobertos em tempo de compilacao (Makefile usa getconf).
 * Fallbacks conservadores para quando a deteccao nao estiver disponivel.
 */
#ifndef L1D_CACHE_BYTES
#define L1D_CACHE_BYTES (32 * 1024)
#endif
#ifndef L2_CACHE_BYTES
#define L2_CACHE_BYTES (256 * 1024)
#endif
#ifndef L3_CACHE_BYTES
#define L3_CACHE_BYTES (8 * 1024 * 1024)
#endif
#ifndef CACHE_LINE_BYTES
#define CACHE_LINE_BYTES 64
#endif

static inline double obter_tempo_segundos(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
}

static inline uint64_t escolher_bloco(uint64_t cache_bytes) {
    /* Heuristica: tres paineis quadrados (A,B,C) de b x b floats ocupam
     * ~75% da cache alvo. Isso favorece reuso de B e C no laço interno. */
    uint64_t alvo = (cache_bytes * 3ULL) / 4ULL;
    uint64_t b = 16;
    while (((b + 16ULL) * (b + 16ULL) * 3ULL * sizeof(float)) <= alvo) {
        b += 16ULL;
    }
    if (b < 16ULL) b = 16ULL;
    if (b > 1024ULL) b = 1024ULL;
    return b;
}

static float* carregar_matriz(const char *caminho, uint64_t *linhas, uint64_t *colunas) {
    FILE *f = fopen(caminho, "rb");
    if (!f) return NULL;

    if (fread(linhas, sizeof(uint64_t), 1, f) != 1 ||
        fread(colunas, sizeof(uint64_t), 1, f) != 1) {
        fclose(f);
        return NULL;
    }

    float *matriz = NULL;
    matriz = (float*)aligned_alloc64((*linhas) * (*colunas) * sizeof(float));
    if (!matriz) {
        fclose(f);
        return NULL;
    }

    if (fread(matriz, sizeof(float), (*linhas) * (*colunas), f) != (*linhas) * (*colunas)) {
        free(matriz);
        fclose(f);
        return NULL;
    }

    fclose(f);
    return matriz;
}

int main(int argc, char *argv[]) {
    if (argc != 4) return 1;

    double tempo_io = 0.0;
    double t_io_inicio = obter_tempo_segundos();

    uint64_t M, K_A, K_B, N;
    float *A = carregar_matriz(argv[1], &M, &K_A);
    float *B = carregar_matriz(argv[2], &K_B, &N);

    if (!A || !B || K_A != K_B) {
        aligned_free64(A);
        aligned_free64(B);
        return 1;
    }
    uint64_t K = K_A;

    float *C = NULL;
    C = (float*)aligned_alloc64(M * N * sizeof(float));
    if (!C) {
        aligned_free64(A);
        aligned_free64(B);
        return 1;
    }
    for (uint64_t i = 0; i < M * N; i++) C[i] = 0.0f;

    tempo_io += obter_tempo_segundos() - t_io_inicio;

    /* Bloco calculado a partir do tamanho da L2 descoberto em tempo de compilacao.
     * A L1D e a linha de cache tambem sao expostas como macros para auditoria. */
    const uint64_t BK = escolher_bloco((uint64_t)L2_CACHE_BYTES);
    const uint64_t BJ = BK;
    const uint64_t BI = BK;

    double t_comp_inicio = obter_tempo_segundos();

    /* Multiplicacao em blocos (tiling) com ordem i-k-j dentro de cada bloco.
     * - Reuso temporal de B[k*N + j] enquanto i varia no bloco.
     * - Reuso temporal de C[i*N + j] enquanto k varia no bloco.
     * - Acesso sequencial em j favorece prefetch e vetorizacao. */
    for (uint64_t ii = 0; ii < M; ii += BI) {
        uint64_t imax = ii + BI < M ? ii + BI : M;
        for (uint64_t kk = 0; kk < K; kk += BK) {
            uint64_t kmax = kk + BK < K ? kk + BK : K;
            for (uint64_t jj = 0; jj < N; jj += BJ) {
                uint64_t jmax = jj + BJ < N ? jj + BJ : N;
                for (uint64_t i = ii; i < imax; i++) {
                    for (uint64_t k = kk; k < kmax; k++) {
                        float a_ik = A[i * K + k];
                        float * restrict c_row = &C[i * N];
                        const float * restrict b_row = &B[k * N];
                        for (uint64_t j = jj; j < jmax; j++) {
                            c_row[j] += a_ik * b_row[j];
                        }
                    }
                }
            }
        }
    }

    double tempo_comp = obter_tempo_segundos() - t_comp_inicio;

    t_io_inicio = obter_tempo_segundos();
    FILE *f_out = fopen(argv[3], "wb");
    if (f_out) {
        fwrite(&M, sizeof(uint64_t), 1, f_out);
        fwrite(&N, sizeof(uint64_t), 1, f_out);
        fwrite(C, sizeof(float), M * N, f_out);
        fclose(f_out);
    }
    tempo_io += obter_tempo_segundos() - t_io_inicio;

    double gflops = (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9);
    printf("TEMPO_IO: %.6f | TEMPO_COMP: %.6f | GFLOPS: %.4f\n", tempo_io, tempo_comp, gflops);

    aligned_free64(A);
    aligned_free64(B);
    aligned_free64(C);
    return 0;
}


