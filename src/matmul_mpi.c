#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <mpi.h>

/*
 * Variacao MPI (>= 3 hospedeiros/processos).
 * Modelo: rank 0 distribui faixas de linhas de A (scatterv) e envia B para todos
 * (broadcast). Cada rank computa C_local = A_local x B e o rank 0 coleta (gatherv).
 * Isso evita dependencias entre processos durante o computo (apenas comunicacao coletiva).
 */

static float* ler_matriz(const char *caminho, uint64_t *linhas, uint64_t *colunas) {
    FILE *f = fopen(caminho, "rb");
    if (!f) return NULL;
    if (fread(linhas, sizeof(uint64_t), 1, f) != 1 ||
        fread(colunas, sizeof(uint64_t), 1, f) != 1) {
        fclose(f);
        return NULL;
    }
    float *m = (float*)malloc((size_t)(*linhas) * (size_t)(*colunas) * sizeof(float));
    if (!m) { fclose(f); return NULL; }
    if (fread(m, sizeof(float), (size_t)(*linhas) * (size_t)(*colunas), f) != (size_t)(*linhas) * (size_t)(*colunas)) {
        free(m); fclose(f); return NULL;
    }
    fclose(f);
    return m;
}

static void calcular_faixas(int world, uint64_t M, int *counts_rows, int *displs_rows) {
    uint64_t base = M / (uint64_t)world;
    uint64_t resto = M % (uint64_t)world;
    int disp = 0;
    for (int r = 0; r < world; r++) {
        uint64_t rows = base + ((uint64_t)r < resto ? 1ULL : 0ULL);
        counts_rows[r] = (int)rows;
        displs_rows[r] = disp;
        disp += (int)rows;
    }
}

int main(int argc, char *argv[]) {
    MPI_Init(&argc, &argv);

    int rank = 0, world = 0;
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &world);

    if (argc != 4) {
        if (rank == 0) fprintf(stderr, "Uso: %s <A.bin> <B.bin> <C.bin>\n", argv[0]);
        MPI_Finalize();
        return 1;
    }
    if (world < 3) {
        if (rank == 0) fprintf(stderr, "Erro: execute com pelo menos 3 processos/hospedeiros (-np >= 3).\n");
        MPI_Finalize();
        return 1;
    }

    uint64_t M = 0, K = 0, K2 = 0, N = 0;
    float *A = NULL, *B = NULL, *C = NULL;
    double tempo_io = 0.0;

    if (rank == 0) {
        double t0 = MPI_Wtime();
        A = ler_matriz(argv[1], &M, &K);
        B = ler_matriz(argv[2], &K2, &N);
        tempo_io += MPI_Wtime() - t0;
        if (!A || !B || K != K2) {
            fprintf(stderr, "Erro: falha ao ler matrizes ou dimensoes incompativeis.\n");
            MPI_Abort(MPI_COMM_WORLD, 2);
        }
        C = (float*)calloc((size_t)M * (size_t)N, sizeof(float));
        if (!C) MPI_Abort(MPI_COMM_WORLD, 3);
    }

    /* Broadcast das dimensoes para todos os processos. */
    uint64_t dims[3] = {M, K, N};
    MPI_Bcast(dims, 3, MPI_UINT64_T, 0, MPI_COMM_WORLD);
    M = dims[0]; K = dims[1]; N = dims[2];

    /* Cada rank calcula quantas linhas de A/C vai processar. */
    int *counts_rows = (int*)malloc((size_t)world * sizeof(int));
    int *displs_rows = (int*)malloc((size_t)world * sizeof(int));
    int *sendcountsA = (int*)malloc((size_t)world * sizeof(int));
    int *displsA     = (int*)malloc((size_t)world * sizeof(int));
    int *recvcountsC = (int*)malloc((size_t)world * sizeof(int));
    int *displsC     = (int*)malloc((size_t)world * sizeof(int));
    if (!counts_rows || !displs_rows || !sendcountsA || !displsA || !recvcountsC || !displsC)
        MPI_Abort(MPI_COMM_WORLD, 4);

    calcular_faixas(world, M, counts_rows, displs_rows);
    for (int r = 0; r < world; r++) {
        sendcountsA[r] = counts_rows[r] * (int)K; /* elementos float */
        displsA[r]     = displs_rows[r] * (int)K;
        recvcountsC[r] = counts_rows[r] * (int)N;
        displsC[r]     = displs_rows[r] * (int)N;
    }

    int local_rows = counts_rows[rank];
    float *A_local = (float*)malloc((size_t)local_rows * (size_t)K * sizeof(float));
    float *C_local = (float*)calloc((size_t)local_rows * (size_t)N, sizeof(float));
    if (rank != 0) B = (float*)malloc((size_t)K * (size_t)N * sizeof(float));
    if (!A_local || !C_local || !B) MPI_Abort(MPI_COMM_WORLD, 5);

    /* Distribuicao de dados: B completo para todos; faixas de A por processo. */
    MPI_Bcast(B, (int)(K * N), MPI_FLOAT, 0, MPI_COMM_WORLD);
    MPI_Scatterv(A, sendcountsA, displsA, MPI_FLOAT,
                 A_local, local_rows * (int)K, MPI_FLOAT,
                 0, MPI_COMM_WORLD);

    MPI_Barrier(MPI_COMM_WORLD);
    double t_comp_inicio = MPI_Wtime();

    /* Computo local: mesma ordem i-k-j (boa localidade) sobre a faixa de linhas. */
    for (int i = 0; i < local_rows; i++) {
        for (uint64_t k = 0; k < K; k++) {
            float a_ik = A_local[(size_t)i * (size_t)K + k];
            float *c_row = &C_local[(size_t)i * (size_t)N];
            const float *b_row = &B[k * N];
            for (uint64_t j = 0; j < N; j++) {
                c_row[j] += a_ik * b_row[j];
            }
        }
    }

    double tempo_comp_local = MPI_Wtime() - t_comp_inicio;
    double tempo_comp = 0.0;
    /* Tempo de computo reportado = max entre ranks (gargalo real do paralelo). */
    MPI_Reduce(&tempo_comp_local, &tempo_comp, 1, MPI_DOUBLE, MPI_MAX, 0, MPI_COMM_WORLD);

    MPI_Gatherv(C_local, local_rows * (int)N, MPI_FLOAT,
                C, recvcountsC, displsC, MPI_FLOAT,
                0, MPI_COMM_WORLD);

    if (rank == 0) {
        double t0 = MPI_Wtime();
        FILE *f_out = fopen(argv[3], "wb");
        if (f_out) {
            fwrite(&M, sizeof(uint64_t), 1, f_out);
            fwrite(&N, sizeof(uint64_t), 1, f_out);
            fwrite(C, sizeof(float), (size_t)M * (size_t)N, f_out);
            fclose(f_out);
        }
        tempo_io += MPI_Wtime() - t0;

        double gflops = (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9);
        printf("TEMPO_IO: %.6f | TEMPO_COMP: %.6f | GFLOPS: %.4f\n", tempo_io, tempo_comp, gflops);
        free(A);
        free(C);
    }

    free(B);
    free(A_local);
    free(C_local);
    free(counts_rows);
    free(displs_rows);
    free(sendcountsA);
    free(displsA);
    free(recvcountsC);
    free(displsC);

    MPI_Finalize();
    return 0;
}
