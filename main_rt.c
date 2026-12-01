/*
 * main_rt.c - Task periodico minimale: anello chiuso  set-point -> MPC_DUT -> plant.
 * Le metriche temporali riguardano SOLO l'azione di controllo (job MPC_DUT tra le due
 * clock_gettime); plant e set-point danno solo realismo e restano fuori dalla misura.
 * Cattura per ogni attivazione: jitter assoluto, jitter relativo, tempo di esecuzione,
 * deadline miss. L'elaborazione (statistiche, DMR) avviene offline sul CSV.
 *
 * Uso: ./main_rt [freq_hz=10000] [cicli=100000] [out.csv=metrics.csv]
 * Priorita' e affinita' si impostano dall'esterno, es.:
 *   sudo chrt -f 98 taskset -c 3 ./main_rt 10000 100000 metrics.csv
 */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <stdbool.h>
#include <time.h>
#include <sys/mman.h>

#include "MPC_DUT.h"
#include "rt_metrics.h"

/* Set-point (build_cl_10k.m): gradino 0 -> 0.01 al ciclo K_STEP */
#define K_STEP   50
#define R_STEP   0.01f

/* Plant (Plant_HIL_ert_rtw/Plant_HIL.c): x(k) = A*x(k-1) + B*u(k-1), y = x1, in single */
static float plant_x[2] = { 0.0f, 0.0f };

static void plant_step(float u) {
    const float x0 = (0.999950111F)  * plant_x[0] + (9.96989402E-5F) * plant_x[1] + (4.98996977E-9F) * u;
    const float x1 = (-0.996989429F) * plant_x[0] + (0.993968189F)   * plant_x[1] + (9.96989402E-5F) * u;
    plant_x[0] = x0;
    plant_x[1] = x1;
}

static inline int64_t ts_ns(const struct timespec *t) {
    return (int64_t)t->tv_sec * 1000000000LL + t->tv_nsec;
}

static inline void ts_add(struct timespec *t, int64_t ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) {
        t->tv_nsec -= 1000000000L;
        t->tv_sec++;
    }
}

int main(int argc, char **argv) {
    const uint32_t freq = (argc > 1) ? (uint32_t)strtoul(argv[1], NULL, 10) : 10000;
    const uint64_t n    = (argc > 2) ? strtoull(argv[2], NULL, 10) : 100000;
    const char    *out  = (argc > 3) ? argv[3] : "metrics.csv";
    if (freq == 0 || n == 0) {
        fprintf(stderr, "Uso: %s [freq_hz] [cicli] [out.csv]\n", argv[0]);
        return EXIT_FAILURE;
    }
    const int64_t T = 1000000000LL / freq;

    rt_sample_t *s = calloc(n, sizeof *s);
    if (!s) {
        fprintf(stderr, "calloc fallita\n");
        return EXIT_FAILURE;
    }
    mlockall(MCL_CURRENT | MCL_FUTURE);   /* niente page fault nel loop */

    MPC_DUT_initialize();

    struct timespec next, t_start, t_end;
    clock_gettime(CLOCK_MONOTONIC, &next);
    ts_add(&next, T);
    int64_t prev_j = 0;
    float   u      = 0.0f;    /* comando applicato al plant (= u_prev del controllore) */
    bool    start  = false;   /* registro di start: ogni toggle avvia un job */

    for (uint64_t k = 0; k < n; ++k) {
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        /* Plant e set-point (fuori dalla misura) */
        plant_step(u);
        rtU.r_hw  = (k >= K_STEP) ? R_STEP : 0.0f;
        rtU.y_hw  = plant_x[0];
        rtU.x2    = plant_x[1];
        rtU.u_hw  = u;
        start     = !start;
        rtU.start = start;

        /* Azione di controllo: un passo per ciclo di clock del DUT finche' busy = 1 */
        clock_gettime(CLOCK_MONOTONIC, &t_start);
        MPC_DUT_step();
        do {
            MPC_DUT_step();
        } while (rtY.busy);
        clock_gettime(CLOCK_MONOTONIC, &t_end);

        u = rtY.u;

        const int64_t target = ts_ns(&next);
        const int64_t j      = ts_ns(&t_start) - target;

        s[k].wakeup_jitter_ns   = j;
        s[k].relative_jitter_ns = (k > 0) ? j - prev_j : 0;
        s[k].exec_time_ns       = ts_ns(&t_end) - ts_ns(&t_start);
        s[k].deadline_miss      = ts_ns(&t_end) > target + T;
        prev_j = j;

        ts_add(&next, T);   /* rilascio successivo: t_target(k+1) = t_target(k) + T */
    }

    printf("r = %.4f, y finale = %.6f, u finale = %.3f\n", (n > K_STEP) ? R_STEP : 0.0f, plant_x[0], u);
    rt_metrics_save_csv(out, s, n);
    free(s);
    return EXIT_SUCCESS;
}
