/* abba_bench.c — Zero-dependency ISO C17 ABBA benchmarking harness (v1.2.0)
 * Companion artifact to ZND-01 v1.2:
 *   "An Adversarial Benchmarking Protocol for Low-Level C/SIMD Systems"
 * Author: R. Morbeck (Merun Labs, Brasilia, DF, Brazil) — ORCID: 0009-0009-8291-4263
 * License: MIT
 *
 * v1.2 Upgrades:
 *   - Safe non-zero core affinity pinning (Core 2 fallback to Core 0; macOS-safe guard)
 *   - Full non-parametric stats: Median, Q1/Q3, rIQR <= 5% gate, 95% Percentile
 *     Bootstrap CI (B=4000, xorshift64*), Exact Wilcoxon Signed-Rank p-value on ln(S_k),
 *     and Cliff's Delta
 *   - Full bit-exact parity verification on BOTH the 1.0 MiB buffer AND the full B=100,000 LCG batch
 *   - Built-in r=3..15 convergence telemetry (reproducing Fig. 1a directly)
 */

#ifdef _WIN32
  #define WIN32_LEAN_AND_MEAN
  #include <windows.h>
#else
  #if defined(__linux__) && !defined(_GNU_SOURCE)
    #define _GNU_SOURCE
  #endif
  #include <time.h>
  #if defined(__linux__)
    #include <pthread.h>
    #include <sched.h>
  #endif
#endif

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#ifdef _MSC_VER
  #define NOINLINE __declspec(noinline)
#else
  #define NOINLINE __attribute__((noinline))
#endif

#define N_ELEM     262144u
#define ROUNDS     15u
#define BOOT_ITERS 4000u

static uint32_t g_data[N_ELEM];
static volatile uint64_t g_sink = 0;

/* --- Full-buffer kernels (1.0 MiB working set) --- */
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

/* Intuitive manual 4-way unroll: exposes compiler-dependent auto-vectorization contrast */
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

/* --- Ultra-short (<100 ns) single-word kernels requiring explicit batching --- */
NOINLINE static uint32_t popcnt32_kern_one(uint32_t v) {
    uint32_t c = 0;
    while (v) { v &= (v - 1u); ++c; }
    return c;
}

NOINLINE static uint32_t popcnt32_swar_one(uint32_t v) {
    v = v - ((v >> 1) & 0x55555555u);
    v = (v & 0x33333333u) + ((v >> 2) & 0x33333333u);
    return (((v + (v >> 4)) & 0x0F0F0F0Fu) * 0x01010101u) >> 24;
}

/* --- Portable monotonic clock (us) & Core >= 2 affinity --- */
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

static int pin_worker_core(void) {
#ifdef _WIN32
    DWORD_PTR pm = 0, sm = 0;
    if (GetProcessAffinityMask(GetCurrentProcess(), &pm, &sm) && (pm & ((DWORD_PTR)1u << 2))) {
        SetThreadAffinityMask(GetCurrentThread(), (DWORD_PTR)1u << 2);
        return 2;
    }
    SetThreadAffinityMask(GetCurrentThread(), (DWORD_PTR)1u);
    return 0;
#elif defined(__linux__)
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(2, &set);
    if (pthread_setaffinity_np(pthread_self(), sizeof(set), &set) == 0) return 2;
    CPU_ZERO(&set);
    CPU_SET(0, &set);
    if (pthread_setaffinity_np(pthread_self(), sizeof(set), &set) == 0) return 0;
    return -1;
#else
    return -1;
#endif
}

static double run_buf_us(uint64_t (*fn)(const uint32_t *, size_t)) {
    double t0 = now_us();
    uint64_t r = fn(g_data, N_ELEM);
    double t1 = now_us();
    g_sink ^= r;
    return t1 - t0;
}

/* Explicit batching wrapper for ultra-short (<100 ns) kernels with anti-DCE sink */
static double run_batched_ns(uint32_t (*fn)(uint32_t), size_t batch_n, uint32_t seed) {
    uint64_t acc = 0;
    uint32_t x = seed;
    double t0 = now_us();
    for (size_t i = 0; i < batch_n; ++i) {
        x = x * 1664525u + 1013904223u;
        acc += fn(x);
    }
    double dt_us = now_us() - t0;
    g_sink ^= acc;
    return (dt_us * 1000.0) / (double)batch_n;
}

/* --- Non-parametric statistics (Median, IQR, 95% Bootstrap CI, Exact Wilcoxon, Cliff's d) --- */
static int cmp_d(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

static double pct_sorted(const double *s, size_t n, double p) {
    double idx = p * (double)(n - 1u);
    size_t lo = (size_t)idx;
    size_t hi = (lo + 1u < n) ? lo + 1u : lo;
    double f = idx - (double)lo;
    return s[lo] * (1.0 - f) + s[hi] * f;
}

static uint64_t xorshift64(uint64_t *s) {
    uint64_t x = *s;
    x ^= x >> 12; x ^= x << 25; x ^= x >> 27;
    *s = x;
    return x * 0x2545F4914F6CDD1DULL;
}

static void boot_ci95(const double *vals, size_t n, uint64_t seed, double *lo, double *hi) {
    static double meds[BOOT_ITERS];
    double tmp[64];
    uint64_t st = seed;
    for (size_t b = 0; b < BOOT_ITERS; ++b) {
        for (size_t i = 0; i < n; ++i) tmp[i] = vals[(size_t)(xorshift64(&st) % (uint64_t)n)];
        qsort(tmp, n, sizeof(double), cmp_d);
        meds[b] = pct_sorted(tmp, n, 0.50);
    }
    qsort(meds, BOOT_ITERS, sizeof(double), cmp_d);
    *lo = pct_sorted(meds, BOOT_ITERS, 0.025);
    *hi = pct_sorted(meds, BOOT_ITERS, 0.975);
}

typedef struct { double ad; int sign; } wdiff_t;
static int cmp_w(const void *a, const void *b) {
    double x = ((const wdiff_t *)a)->ad, y = ((const wdiff_t *)b)->ad;
    return (x > y) - (x < y);
}

static double wilcoxon_p_exact(const double *a, const double *b, size_t n) {
    wdiff_t d[32];
    size_t m = 0;
    for (size_t i = 0; i < n; ++i) {
        double v = (a[i] > 0.0 && b[i] > 0.0) ? log(a[i] / b[i]) : (a[i] - b[i]);
        if (fabs(v) > 1e-15) { d[m].ad = fabs(v); d[m].sign = (v > 0.0) ? 1 : -1; m++; }
    }
    if (m == 0) return 1.0;
    qsort(d, m, sizeof(wdiff_t), cmp_w);
    double r[32];
    for (size_t i = 0; i < m; ) {
        size_t j = i + 1u;
        while (j < m && fabs(d[j].ad - d[i].ad) <= 1e-15) j++;
        double avg = 0.5 * (double)(i + 1u + j);
        for (size_t k = i; k < j; ++k) r[k] = avg;
        i = j;
    }
    double wp = 0.0, wn = 0.0;
    for (size_t i = 0; i < m; ++i) { if (d[i].sign > 0) wp += r[i]; else wn += r[i]; }
    double wobs = (wp < wn) ? wp : wn;
    uint32_t tot = 1u << (unsigned)m, ext = 0;
    for (uint32_t mask = 0; mask < tot; ++mask) {
        double s = 0.0;
        for (size_t i = 0; i < m; ++i) if ((mask >> (unsigned)i) & 1u) s += r[i];
        if (s <= wobs + 1e-12) ext++;
    }
    double p = 2.0 * (double)ext / (double)tot;
    return (p > 1.0) ? 1.0 : p;
}

static double cliffs_delta(const double *a, const double *b, size_t n) {
    int64_t gt = 0, lt = 0;
    for (size_t i = 0; i < n; ++i)
        for (size_t j = 0; j < n; ++j) {
            if (a[i] > b[j]) gt++;
            else if (a[i] < b[j]) lt++;
        }
    return (double)(gt - lt) / ((double)n * (double)n);
}

static void summarize_series(const char *label, const double *vals, size_t n, const char *unit) {
    double tmp[64], lo = 0.0, hi = 0.0;
    for (size_t i = 0; i < n; ++i) tmp[i] = vals[i];
    qsort(tmp, n, sizeof(double), cmp_d);
    double med = pct_sorted(tmp, n, 0.50);
    double q1  = pct_sorted(tmp, n, 0.25);
    double q3  = pct_sorted(tmp, n, 0.75);
    double riqr = (med > 0.0) ? ((q3 - q1) / med * 100.0) : 0.0;
    boot_ci95(vals, n, 0x9e3779b97f4a7c15ULL ^ (uint64_t)n, &lo, &hi);
    const char *gate = (riqr <= 5.0) ? "PASS" : "NOISY";
    printf("%-24s | med=%8.2f %-2s [95%% CI: %7.2f, %7.2f] | rIQR=%5.2f%% | %s\n",
           label, med, unit, lo, hi, riqr, gate);
}

static void summarize_pair(const char *label, const double *a_mid, const double *b_mid, const double *spd, size_t n) {
    double tmp[64], lo = 0.0, hi = 0.0;
    for (size_t i = 0; i < n; ++i) tmp[i] = spd[i];
    qsort(tmp, n, sizeof(double), cmp_d);
    double med  = pct_sorted(tmp, n, 0.50);
    double q1   = pct_sorted(tmp, n, 0.25);
    double q3   = pct_sorted(tmp, n, 0.75);
    double riqr = (med > 0.0) ? ((q3 - q1) / med * 100.0) : 0.0;
    boot_ci95(spd, n, 0x243f6a8885a308d3ULL ^ (uint64_t)n, &lo, &hi);
    double wp = wilcoxon_p_exact(a_mid, b_mid, n);
    double cd = cliffs_delta(a_mid, b_mid, n);
    const char *gate = (riqr <= 5.0) ? "PASS" : "NOISY";
    printf("%-24s | med=%8.3fx [95%% CI: %6.3f, %6.3f] | rIQR=%5.2f%% | W_p=%.2e | Cliff=%+.2f | %s\n",
           label, med, lo, hi, riqr, wp, cd, gate);
}

int main(void) {
    int core = pin_worker_core();
    for (size_t i = 0; i < N_ELEM; ++i)
        g_data[i] = (uint32_t)((i * 2654435761u) ^ (i >> 3));

    /* Gate 1: Bit-Exact Functional Parity across full 1.0 MiB vector AND full B=100,000 LCG batch */
    const size_t BATCH_N = 100000u;
    uint64_t r0 = popcnt_kernighan(g_data, N_ELEM);
    uint64_t r1 = popcnt_swar(g_data, N_ELEM);
    uint64_t r2 = popcnt_swar_u4(g_data, N_ELEM);
    uint64_t b0 = 0, b1 = 0;
    uint32_t x_chk = 0x12345678u;
    for (size_t i = 0; i < BATCH_N; ++i) {
        x_chk = x_chk * 1664525u + 1013904223u;
        b0 += popcnt32_kern_one(x_chk);
        b1 += popcnt32_swar_one(x_chk);
    }
    if (r0 != r1 || r0 != r2 || b0 != b1) {
        fprintf(stderr, "PARITY FAIL\n");
        return 1;
    }
    printf("ABBA_BENCH v1.2 | pinned_core=%d | Parity OK: total_bits=%llu (N=%u, 1.0 MiB) | batch_lcg_bits=%llu (B=%u)\n",
           core, (unsigned long long)r0, (unsigned)N_ELEM, (unsigned long long)b0, (unsigned)BATCH_N);

    /* Warmup */
    for (int w = 0; w < 8; ++w) {
        run_buf_us(popcnt_kernighan);
        run_buf_us(popcnt_swar);
        run_buf_us(popcnt_swar_u4);
    }

    /* Pair 1: Kernighan vs SWAR-1x */
    double a1[2*ROUNDS], b1_arr[2*ROUNDS], a1_m[ROUNDS], b1_m[ROUNDS], spd1[ROUNDS];
    for (size_t r = 0; r < ROUNDS; ++r) {
        a1[2*r]     = run_buf_us(popcnt_kernighan);
        b1_arr[2*r] = run_buf_us(popcnt_swar);
        b1_arr[2*r+1] = run_buf_us(popcnt_swar);
        a1[2*r+1]   = run_buf_us(popcnt_kernighan);
        a1_m[r] = 0.5 * (a1[2*r] + a1[2*r+1]);
        b1_m[r] = 0.5 * (b1_arr[2*r] + b1_arr[2*r+1]);
        spd1[r] = a1_m[r] / b1_m[r];
    }
    summarize_series("Kernighan (unpaired)", a1, 2*ROUNDS, "us");
    summarize_series("SWAR-1x (unpaired)",   b1_arr, 2*ROUNDS, "us");
    summarize_pair  ("ABBA SWAR-1x / Kern",  a1_m, b1_m, spd1, ROUNDS);

    /* Reproducible r=3..15 convergence trace for Pair 1 */
    printf("R_CONVERGENCE_PAIR1");
    for (size_t k = 3u; k <= ROUNDS; k += 2u) {
        double tmp[64];
        for (size_t i = 0; i < k; ++i) tmp[i] = spd1[i];
        qsort(tmp, k, sizeof(double), cmp_d);
        double m = pct_sorted(tmp, k, 0.50);
        double rq = (m > 0.0) ? ((pct_sorted(tmp, k, 0.75) - pct_sorted(tmp, k, 0.25)) / m * 100.0) : 0.0;
        printf(" r=%u:%.2f%%", (unsigned)k, rq);
    }
    printf("\n");

    /* Pair 2: SWAR-1x vs SWAR-U4 */
    double a2[2*ROUNDS], b2_arr[2*ROUNDS], a2_m[ROUNDS], b2_m[ROUNDS], spd2[ROUNDS];
    for (size_t r = 0; r < ROUNDS; ++r) {
        a2[2*r]       = run_buf_us(popcnt_swar);
        b2_arr[2*r]   = run_buf_us(popcnt_swar_u4);
        b2_arr[2*r+1] = run_buf_us(popcnt_swar_u4);
        a2[2*r+1]     = run_buf_us(popcnt_swar);
        a2_m[r] = 0.5 * (a2[2*r] + a2[2*r+1]);
        b2_m[r] = 0.5 * (b2_arr[2*r] + b2_arr[2*r+1]);
        spd2[r] = a2_m[r] / b2_m[r];
    }
    summarize_series("SWAR-1x (pair 2)",     a2, 2*ROUNDS, "us");
    summarize_series("SWAR-U4 (pair 2)",     b2_arr, 2*ROUNDS, "us");
    summarize_pair  ("ABBA SWAR-U4 / 1x",    a2_m, b2_m, spd2, ROUNDS);

    /* Pair 3: Ultra-short (<100 ns) single-word batching demo (B = 100,000 calls/sample) */
    double a3_m[ROUNDS], b3_m[ROUNDS], spd3[ROUNDS];
    for (size_t r = 0; r < ROUNDS; ++r) {
        uint32_t sd = 0x12345678u + (uint32_t)r * 2654435761u;
        double ta1 = run_batched_ns(popcnt32_kern_one, BATCH_N, sd);
        double tb1 = run_batched_ns(popcnt32_swar_one, BATCH_N, sd);
        double tb2 = run_batched_ns(popcnt32_swar_one, BATCH_N, sd);
        double ta2 = run_batched_ns(popcnt32_kern_one, BATCH_N, sd);
        a3_m[r] = 0.5 * (ta1 + ta2);
        b3_m[r] = 0.5 * (tb1 + tb2);
        spd3[r] = a3_m[r] / b3_m[r];
    }
    summarize_series("Kern-1w batched (ns)", a3_m, ROUNDS, "ns");
    summarize_series("SWAR-1w batched (ns)", b3_m, ROUNDS, "ns");
    summarize_pair  ("ABBA 1w SWAR/Kern",    a3_m, b3_m, spd3, ROUNDS);

    return 0;
}
