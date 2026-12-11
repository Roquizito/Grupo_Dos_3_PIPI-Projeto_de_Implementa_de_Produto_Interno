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
#include <omp.h>

static inline double obter_tempo_segundos(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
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

    /* Diretivas OpenMP:
     * - parallel: cria a equipe de threads uma unica vez (evita overhead por iteracao).
     * - for schedule(static): divide as linhas de C igualmente; custo por linha e uniforme.
     * - collapse(1) implicito: paralelizamos apenas i para manter a escrita em C[i,*] exclusiva
     *   por thread (sem race/atomics) e preservar o acesso sequencial a B no laço j.
     * - Variaveis: A,B,C,K,N compartilhadas (somente leitura/escrita disjunta por linha);
     *   indices e acumuladores sao privados por iteracao/thread. */
    double t_comp_inicio = obter_tempo_segundos();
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


