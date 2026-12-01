#!/usr/bin/env bash
# ==============================================================================
# Setup Runtime CPU Isolation for Intel i5-1135G7 (8 logical CPUs: 0-7)
# RT target   : logical CPU 3 (where `taskset -c 3 ./main_rt` runs), on physical core 3.
#               Its SMT sibling, logical CPU 7, is taken offline.
# Non-isolated: logical CPUs 0,1,2,4,5,6 (physical cores 0, 1, 2)
# Project: "Can Real-Time Linux Compete with FPGAs for Control Applications?"
#
# Flow:
#   1. Pre-check: verify that the kernel has ACTUALLY isolated CPU 3
#      (isolcpus / nohz_full from bootargs) and that CPU 7 is either isolated or
#      already offline (README `nosmt` variant). If not -> exit without touching anything.
#   2. For each runtime setting, read the current state and write only if it
#      differs from the desired value ([=] already ok, [OK] changed).
# ==============================================================================

set -o errexit
set -o nounset
set -o pipefail

# ==============================================================================
# Host CPU Topology Configuration (11th Gen Intel Core i5-1135G7 @ 2.40GHz)
# (verified with /sys/devices/system/cpu/cpu*/topology/thread_siblings_list)
#   - Physical Core 0: logical CPUs 0, 4
#   - Physical Core 1: logical CPUs 1, 5
#   - Physical Core 2: logical CPUs 2, 6
#   - Physical Core 3: logical CPUs 3, 7 (dedicated to Real-Time: task on CPU 3, CPU 7 offline)
# ==============================================================================
ISOLATED_CPU=3
SIBLING_CPU=7
NON_ISOLATED_CPUS="0-2,4-6"
# bits 0,1,2,4,5,6 -> 1+2+4+16+32+64 = 119 = 0x77
NON_ISOLATED_HEX_MASK="77"
GRUB_HINT="isolcpus=managed_irq,domain,3,7 nohz_full=3,7 rcu_nocbs=3,7 irqaffinity=0-2,4-6"

SYS_CPU=/sys/devices/system/cpu
CHANGED=0

# ------------------------------------------------------------------------------
# Helpers
# ------------------------------------------------------------------------------

# Expand a cpulist ("0-2,4-6") into a space-separated list of numbers.
expand_cpulist() {
    local list="$1" out="" part a b i
    [[ -z "$list" || "$list" == "(null)" ]] && { echo ""; return; }
    IFS=',' read -ra parts <<< "$list"
    for part in "${parts[@]}"; do
        if [[ "$part" == *-* ]]; then
            a=${part%-*}; b=${part#*-}
            for ((i = a; i <= b; i++)); do out+="$i "; done
        else
            out+="$part "
        fi
    done
    echo "$out"
}

# True if CPU $1 is contained in cpulist $2.
cpu_in_list() {
    local cpu="$1" c
    for c in $(expand_cpulist "$2"); do
        [[ "$c" == "$cpu" ]] && return 0
    done
    return 1
}

# Normalize a hex mask ("00000000,000000ff" -> "ff").
norm_mask() {
    local m="${1//,/}"
    printf '%x' "$((16#${m:-0}))"
}

# Write $2 to $1 only if the current value differs. $3 = label.
set_if_needed() {
    local path="$1" want="$2" label="$3" cur
    [[ -f "$path" ]] || { echo "    [INFO] ${label}: ${path} not present, skipping."; return 0; }
    cur=$(cat "$path")
    if [[ "$cur" == "$want" ]]; then
        echo "    [=]  ${label} already set to '${want}'."
    elif echo "$want" > "$path" 2>/dev/null; then
        echo "    [OK] ${label}: '${cur}' -> '${want}'."
        CHANGED=$((CHANGED + 1))
    else
        echo "    [!]  ${label}: unable to write '${want}' (current '${cur}')." >&2
    fi
}

# Like set_if_needed, but compares normalized hex masks.
set_mask_if_needed() {
    local path="$1" want="$2" cur
    [[ -f "$path" ]] || return 2
    cur=$(cat "$path")
    [[ "$(norm_mask "$cur")" == "$(norm_mask "$want")" ]] && return 1
    echo "$want" > "$path" 2>/dev/null && return 0
    return 3
}

# ------------------------------------------------------------------------------
# 0. Root
# ------------------------------------------------------------------------------
if [[ $EUID -ne 0 ]]; then
   echo "[-] Error: this script must be run as root (sudo)." >&2
   exit 1
fi

echo "=============================================================================="
echo "[+] Configuring isolation of CPU ${ISOLATED_CPU} (Host: Intel i5-1135G7 8 CPUs)"
echo "    Isolated Real-Time core : CPU ${ISOLATED_CPU}"
echo "    Related SMT sibling     : CPU ${SIBLING_CPU}"
echo "    Non-isolated cores      : ${NON_ISOLATED_CPUS} (Hex mask: 0x${NON_ISOLATED_HEX_MASK})"
echo "=============================================================================="

# ------------------------------------------------------------------------------
# 1. PRE-CHECK: has the kernel actually isolated the CPUs? (no changes here)
# ------------------------------------------------------------------------------
echo "[+] Kernel isolation pre-check (bootargs)..."
ISOLATED_LIST=$(cat "${SYS_CPU}/isolated" 2>/dev/null || echo "")
NOHZ_LIST=$(cat "${SYS_CPU}/nohz_full" 2>/dev/null || echo "")
[[ "$NOHZ_LIST" == *"(null)"* ]] && NOHZ_LIST=""
NOHZ_LIST=${NOHZ_LIST// /}

echo "    /proc/cmdline   : $(cat /proc/cmdline)"
echo "    Isolated cores  : ${ISOLATED_LIST:-none}"
echo "    nohz_full cores : ${NOHZ_LIST:-none}"

PRECHECK_OK=1
if ! cpu_in_list "$ISOLATED_CPU" "$ISOLATED_LIST"; then
    echo "    [-] CPU ${ISOLATED_CPU} is NOT isolated (missing from isolcpus)." >&2
    PRECHECK_OK=0
fi
# Sibling: either isolated (isolcpus=...,3,7) or offline (nosmt variant, isolcpus=...,3).
SIBLING_ONLINE=$(cat "${SYS_CPU}/cpu${SIBLING_CPU}/online" 2>/dev/null || echo 0)
if [[ "$SIBLING_ONLINE" == "1" ]] && ! cpu_in_list "$SIBLING_CPU" "$ISOLATED_LIST"; then
    echo "    [-] SMT sibling CPU ${SIBLING_CPU} is online but NOT isolated." >&2
    PRECHECK_OK=0
fi
# Topology sanity check: CPU 3 and CPU 7 must be on the same physical core.
if [[ "$SIBLING_ONLINE" == "1" ]] && \
   ! cpu_in_list "$SIBLING_CPU" "$(cat ${SYS_CPU}/cpu${ISOLATED_CPU}/topology/thread_siblings_list)"; then
    echo "    [-] CPU ${SIBLING_CPU} is not the SMT sibling of CPU ${ISOLATED_CPU}: check the topology." >&2
    PRECHECK_OK=0
fi
if ! cpu_in_list "$ISOLATED_CPU" "$NOHZ_LIST"; then
    echo "    [!] CPU ${ISOLATED_CPU} is not in nohz_full (tick not disabled)." >&2
fi

if [[ $PRECHECK_OK -eq 0 ]]; then
    echo "==============================================================================" >&2
    echo "[-] Kernel isolation missing: no changes applied." >&2
    echo "    Add to GRUB_CMDLINE_LINUX_DEFAULT in /etc/default/grub:" >&2
    echo "      ${GRUB_HINT}" >&2
    echo "    then: sudo update-grub (or grub-mkconfig -o /boot/grub/grub.cfg) and reboot." >&2
    echo "==============================================================================" >&2
    exit 1
fi
echo "    [OK] CPU ${ISOLATED_CPU} isolated by the kernel (sibling CPU ${SIBLING_CPU}: $([[ "$SIBLING_ONLINE" == "1" ]] && echo isolated || echo offline))."

# ------------------------------------------------------------------------------
# 2. SMT sibling offline
# ------------------------------------------------------------------------------
echo "[+] Hyper-Threading sibling CPU ${SIBLING_CPU}..."
set_if_needed "${SYS_CPU}/cpu${SIBLING_CPU}/online" 0 "CPU ${SIBLING_CPU} online"

# ------------------------------------------------------------------------------
# 3. 'performance' governor + Turbo off
# ------------------------------------------------------------------------------
echo "[+] 'performance' governor on online cores..."
GOV_CHANGED=0; GOV_TOTAL=0
for gov in "${SYS_CPU}"/cpu[0-9]*/cpufreq/scaling_governor; do
    [[ -f "$gov" ]] || continue
    GOV_TOTAL=$((GOV_TOTAL + 1))
    if [[ "$(cat "$gov")" != "performance" ]]; then
        echo performance > "$gov" 2>/dev/null && GOV_CHANGED=$((GOV_CHANGED + 1))
    fi
done
if [[ $GOV_CHANGED -eq 0 ]]; then
    echo "    [=]  Governor already 'performance' on ${GOV_TOTAL} cores."
else
    echo "    [OK] Governor set to 'performance' on ${GOV_CHANGED}/${GOV_TOTAL} cores."
    CHANGED=$((CHANGED + GOV_CHANGED))
fi

if [[ -f "${SYS_CPU}/intel_pstate/no_turbo" ]]; then
    set_if_needed "${SYS_CPU}/intel_pstate/no_turbo" 1 "Intel Turbo (no_turbo)"
elif [[ -f "${SYS_CPU}/cpufreq/boost" ]]; then
    set_if_needed "${SYS_CPU}/cpufreq/boost" 0 "CPU boost"
fi

# ------------------------------------------------------------------------------
# 4. Scheduler: timer migration and RT throttling
# ------------------------------------------------------------------------------
echo "[+] Real-Time scheduler..."
set_if_needed /proc/sys/kernel/timer_migration 0 "timer_migration"
set_if_needed /proc/sys/kernel/sched_rt_runtime_us -1 "sched_rt_runtime_us"

# ------------------------------------------------------------------------------
# 5. irqbalance
# ------------------------------------------------------------------------------
echo "[+] irqbalance daemon..."
if systemctl list-unit-files 2>/dev/null | grep -q "irqbalance.service"; then
    if systemctl is-active --quiet irqbalance || systemctl is-enabled --quiet irqbalance 2>/dev/null; then
        systemctl stop irqbalance 2>/dev/null || true
        systemctl disable irqbalance 2>/dev/null || true
        echo "    [OK] irqbalance stopped and disabled."
        CHANGED=$((CHANGED + 1))
    else
        echo "    [=]  irqbalance already stopped and disabled."
    fi
else
    echo "    [=]  irqbalance not installed."
fi

# ------------------------------------------------------------------------------
# 6. IRQ affinity on non-isolated cores
# ------------------------------------------------------------------------------
echo "[+] IRQ affinity (mask 0x${NON_ISOLATED_HEX_MASK})..."
if set_mask_if_needed /proc/irq/default_smp_affinity "$NON_ISOLATED_HEX_MASK"; then
    echo "    [OK] default_smp_affinity -> 0x${NON_ISOLATED_HEX_MASK}."
    CHANGED=$((CHANGED + 1))
else
    [[ $? -eq 1 ]] && echo "    [=]  default_smp_affinity already set to 0x${NON_ISOLATED_HEX_MASK}."
fi

IRQ_CHANGED=0; IRQ_OK=0; IRQ_FAIL=0
for irq_affinity in /proc/irq/*/smp_affinity; do
    rc=0; set_mask_if_needed "$irq_affinity" "$NON_ISOLATED_HEX_MASK" || rc=$?
    case $rc in
        0) IRQ_CHANGED=$((IRQ_CHANGED + 1)) ;;
        1) IRQ_OK=$((IRQ_OK + 1)) ;;
        3) IRQ_FAIL=$((IRQ_FAIL + 1)) ;;  # non-movable IRQs (local timers etc.)
    esac
done
echo "    [OK] IRQs: ${IRQ_CHANGED} changed, ${IRQ_OK} already correct, ${IRQ_FAIL} not movable."
CHANGED=$((CHANGED + IRQ_CHANGED))

# ------------------------------------------------------------------------------
# 7. Unbound workqueues
# ------------------------------------------------------------------------------
echo "[+] Unbound workqueues..."
rc=0; set_mask_if_needed /sys/devices/virtual/workqueue/cpumask "$NON_ISOLATED_HEX_MASK" || rc=$?
case $rc in
    0) echo "    [OK] Workqueue cpumask -> 0x${NON_ISOLATED_HEX_MASK}."; CHANGED=$((CHANGED + 1)) ;;
    1) echo "    [=]  Workqueue cpumask already set to 0x${NON_ISOLATED_HEX_MASK}." ;;
    2) echo "    [INFO] Workqueue cpumask not present." ;;
    3) echo "    [!]  Unable to write workqueue cpumask." >&2 ;;
esac

# ------------------------------------------------------------------------------
# 8. RCU / kworker kernel threads
# ------------------------------------------------------------------------------
echo "[+] RCU / kworker threads on cores ${NON_ISOLATED_CPUS}..."
for name in rcu kworker; do
    T_CHANGED=0; T_OK=0
    for pid in $(pgrep "$name" 2>/dev/null || true); do
        cur=$(taskset -p "$pid" 2>/dev/null | awk '{print $NF}') || continue
        [[ -z "$cur" ]] && continue
        if [[ "$(norm_mask "$cur")" == "$(norm_mask "$NON_ISOLATED_HEX_MASK")" ]]; then
            T_OK=$((T_OK + 1))
        elif taskset -pc "${NON_ISOLATED_CPUS}" "$pid" > /dev/null 2>&1; then
            T_CHANGED=$((T_CHANGED + 1))
        fi
    done
    echo "    [OK] ${name}: ${T_CHANGED} pinned, ${T_OK} already correct (per-CPU threads cannot be moved)."
    CHANGED=$((CHANGED + T_CHANGED))
done

# ------------------------------------------------------------------------------
# Summary
# ------------------------------------------------------------------------------
echo "=============================================================================="
if [[ $CHANGED -eq 0 ]]; then
    echo "[+] System already configured: no changes needed."
else
    echo "[+] Configuration complete: ${CHANGED} changes applied."
fi
echo "    Online CPUs    : $(cat ${SYS_CPU}/online)"
echo "    Isolated cores : ${ISOLATED_LIST}"
echo "    Tickless cores : ${NOHZ_LIST:-none}"
echo "=============================================================================="
