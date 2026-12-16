/* abba_bench.c — Minimal, zero-dependency ISO C17 ABBA benchmarking harness
 * Companion artifact to ZND-01:
 *   "An Adversarial Benchmarking Protocol for Low-Level C/SIMD Systems"
 * Author: R. Morbeck (Merun Labs, Brasilia, DF, Brazil) — MIT License
 *
 * Portable across Windows (MSVC x64 /O2) and POSIX (GCC/Clang -O2).
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#ifdef _WIN32
  #define WIN32_LEAN_AND_MEAN
  #include <windows.h>
#else
  #include <time.h>
#endif

#ifdef _MSC_VER
  #define NOINLINE __declspec(noinline)
#else
  #define NOINLINE __attribute__((noinline))
#endif

#define N_ELEM 262144
#define ROUNDS 15

static uint32_t g_data[N_ELEM];
static volatile uint64_t g_sink = 0;

NOINLINE static uint64_t popcnt_kernighan(const uint32_t *a, size_t n) {
    uint64_t sum = 0;
    for (size_t i = 0; i < n; ++i) {
        uint32_t v = a[i], c = 0;
        while (v) { v &= (v - 1u); ++c; }
        sum += c;
    }
    return sum;
}

NOINLINE static uint64_t popcnt_swar(const uint32_t *a, size_t n) {
    uint64_t sum = 0;
    for (size_t i = 0; i < n; ++i) {
        uint32_t v = a[i];
        v = v - ((v >> 1) & 0x55555555u);
        v = (v & 0x33333333u) + ((v >> 2) & 0x33333333u);
        sum += (((v + (v >> 4)) & 0x0F0F0F0Fu) * 0x01010101u) >> 24;
    }
    return sum;
}

/* Intuitive manual 4-way unroll: demonstrates a real Class A regression on MSVC /O2 */
NOINLINE static uint64_t popcnt_swar_u4(const uint32_t *a, size_t n) {
    uint64_t s0 = 0, s1 = 0, s2 = 0, s3 = 0;
    for (size_t i = 0; i < n; i += 4) {
        uint32_t v0 = a[i], v1 = a[i+1], v2 = a[i+2], v3 = a[i+3];
        v0 = v0 - ((v0 >> 1) & 0x55555555u);
        v1 = v1 - ((v1 >> 1) & 0x55555555u);
        v2 = v2 - ((v2 >> 1) & 0x55555555u);
        v3 = v3 - ((v3 >> 1) & 0x55555555u);
        v0 = (v0 & 0x33333333u) + ((v0 >> 2) & 0x33333333u);
        v1 = (v1 & 0x33333333u) + ((v1 >> 2) & 0x33333333u);
        v2 = (v2 & 0x33333333u) + ((v2 >> 2) & 0x33333333u);
        v3 = (v3 & 0x33333333u) + ((v3 >> 2) & 0x33333333u);
        s0 += (((v0 + (v0 >> 4)) & 0x0F0F0F0Fu) * 0x01010101u) >> 24;
        s1 += (((v1 + (v1 >> 4)) & 0x0F0F0F0Fu) * 0x01010101u) >> 24;
        s2 += (((v2 + (v2 >> 4)) & 0x0F0F0F0Fu) * 0x01010101u) >> 24;
        s3 += (((v3 + (v3 >> 4)) & 0x0F0F0F0Fu) * 0x01010101u) >> 24;
    }
    return s0 + s1 + s2 + s3;
}

static double now_us(void) {
#ifdef _WIN32
    static double inv_freq_us = 0.0;
    if (inv_freq_us == 0.0) {
        LARGE_INTEGER f;
        QueryPerformanceFrequency(&f);
        inv_freq_us = 1e6 / (double)f.QuadPart;
    }
    LARGE_INTEGER t;
    QueryPerformanceCounter(&t);
    return (double)t.QuadPart * inv_freq_us;
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec * 1e6 + (double)ts.tv_nsec * 1e-3;
#endif
}

static double run_us(uint64_t (*fn)(const uint32_t*, size_t)) {
    double t0 = now_us();
    uint64_t r = fn(g_data, N_ELEM);
    double t1 = now_us();
    g_sink ^= r;
    return t1 - t0;
}

static int cmp_d(const void *a, const void *b) {
    double x = *(const double*)a, y = *(const double*)b;
    return (x > y) - (x < y);
}

static void summarize(const char *label, const double *vals, int n, const char *unit) {
    double tmp[64];
    for (int i = 0; i < n; ++i) tmp[i] = vals[i];
    qsort(tmp, (size_t)n, sizeof(double), cmp_d);
    double med = (n % 2) ? tmp[n/2] : 0.5 * (tmp[n/2 - 1] + tmp[n/2]);
    double q1 = tmp[n / 4], q3 = tmp[(3 * n) / 4];
    double riqr = (q3 - q1) / med * 100.0;
    const char *gate = (riqr <= 5.0) ? "PASS" : "NOISY";
    printf("%-22s | med=%8.2f %-2s | Q1=%7.2f | Q3=%7.2f | rIQR=%5.2f%% | %s\n",
           label, med, unit, q1, q3, riqr, gate);
}

int main(void) {
    for (size_t i = 0; i < N_ELEM; ++i)
        g_data[i] = (uint32_t)((i * 2654435761u) ^ (i >> 3));

    /* Gate 1: Exact Functional Parity */
    uint64_t r0 = popcnt_kernighan(g_data, N_ELEM);
    uint64_t r1 = popcnt_swar(g_data, N_ELEM);
    uint64_t r2 = popcnt_swar_u4(g_data, N_ELEM);
    if (r0 != r1 || r0 != r2) {
        fprintf(stderr, "PARITY FAIL: %llu != %llu != %llu\n",
                (unsigned long long)r0, (unsigned long long)r1, (unsigned long long)r2);
        return 1;
    }
    printf("Parity OK: total_bits=%llu (N=%d)\n", (unsigned long long)r0, N_ELEM);

    /* Gate 3: Warmup */
    for (int w = 0; w < 5; ++w) {
        run_us(popcnt_kernighan);
        run_us(popcnt_swar);
        run_us(popcnt_swar_u4);
    }

    /* Pair 1: Kernighan vs SWAR-1x */
    double a1[2*ROUNDS], b1[2*ROUNDS], spd1[ROUNDS];
    for (int r = 0; r < ROUNDS; ++r) {
        a1[2*r]   = run_us(popcnt_kernighan);
        b1[2*r]   = run_us(popcnt_swar);
        b1[2*r+1] = run_us(popcnt_swar);
        a1[2*r+1] = run_us(popcnt_kernighan);
        spd1[r] = (a1[2*r] + a1[2*r+1]) / (b1[2*r] + b1[2*r+1]);
    }
    summarize("Kernighan (unpaired)", a1, 2*ROUNDS, "us");
    summarize("SWAR-1x (unpaired)",   b1, 2*ROUNDS, "us");
    summarize("Paired ABBA SWAR/Kern", spd1, ROUNDS, "x");

    /* Pair 2: SWAR-1x vs SWAR-U4 */
    double a2[2*ROUNDS], b2[2*ROUNDS], spd2[ROUNDS];
    for (int r = 0; r < ROUNDS; ++r) {
        a2[2*r]   = run_us(popcnt_swar);
        b2[2*r]   = run_us(popcnt_swar_u4);
        b2[2*r+1] = run_us(popcnt_swar_u4);
        a2[2*r+1] = run_us(popcnt_swar);
        spd2[r] = (a2[2*r] + a2[2*r+1]) / (b2[2*r] + b2[2*r+1]);
    }
    summarize("SWAR-1x (pair 2)",     a2, 2*ROUNDS, "us");
    summarize("SWAR-U4 (pair 2)",     b2, 2*ROUNDS, "us");
    summarize("Paired ABBA U4/1x",    spd2, ROUNDS, "x");

    return 0;
}
