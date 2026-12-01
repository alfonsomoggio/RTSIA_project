#ifndef RT_METRICS_H
#define RT_METRICS_H

#include <stdint.h>

/* Campione catturato a ogni attivazione k del task periodico. */
typedef struct {
    int64_t wakeup_jitter_ns;   /* Jitter assoluto  J_k = t_start - t_target   */
    int64_t relative_jitter_ns; /* Jitter relativo  J_k - J_(k-1)              */
    int64_t exec_time_ns;       /* Tempo di esecuzione C_k = t_end - t_start   */
    uint8_t deadline_miss;      /* 1 se t_end > t_target + T (deadline D = T)  */
} rt_sample_t;

int rt_metrics_save_csv(const char *path, const rt_sample_t *s, uint64_t n);

#endif
