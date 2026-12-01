#include <stdio.h>
#include <inttypes.h>
#include "rt_metrics.h"

int rt_metrics_save_csv(const char *path, const rt_sample_t *s, uint64_t n) {
    FILE *fp = fopen(path, "w");
    if (!fp) {
        perror("fopen");
        return -1;
    }
    fprintf(fp, "k,wakeup_jitter_ns,relative_jitter_ns,exec_time_ns,deadline_miss\n");
    for (uint64_t k = 0; k < n; ++k) {
        fprintf(fp, "%" PRIu64 ",%" PRId64 ",%" PRId64 ",%" PRId64 ",%u\n",
                k, s[k].wakeup_jitter_ns, s[k].relative_jitter_ns,
                s[k].exec_time_ns, s[k].deadline_miss);
    }
    fclose(fp);
    return 0;
}
