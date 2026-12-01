This repository contains the files and instructions required to reproduce the FPGA and Linux real time experiments conducted as part of the project.

# Requirements
## Hardware
The following hardware is required:
- Xilinx ZCU102 development board.
- Host computer with Ubuntu LTS 24.04.4.
- USB cable.
- Ethernet cable.
## Software
The following software tools are required:
- MATLAB R2025b.
- Simulink.
- Xilinx Vivado 2024.1.

The following MATLAB Add-Ons are required:
- Embedded Coder
- HDL Coder
- HDL Coder Support Package for AMD FPGA and SoC Devices.
- SoC Blockset Support Package for AMD FPGA and SoC Devices.

# FPGA
The following steps describe the procedure to reproduce the FPGA implementation and run the experiments.

## Step 1 - Prepare the SD Card
Before running the experiments, the ZCU102 requires a board-specific firmware image on the SD card.

This image is provided by the SoC Blockset Support Package for AMD FPGA and SoC Devices and includes the bootloader and embedded Linux environment required for interaction with the target board.

To prepare the SD card:
- Insert an SD card (at least 4 GB, formatted as FAT32) into the host computer.
- Open the Hardware Setup tool from the HDL Coder environment.
- Select the Xilinx ZCU102 development board.
- Follow the setup procedure until the Write Firmware step.
- Select the SD card drive and click Write to copy the firmware image onto the card.
- Once the operation is complete, safely eject the SD card and insert it into the ZCU102 board.

## Step 2 - Build the Simulink Model
The first step is to build the Simulink model and initialize the MATLAB workspace by running the appropriate MATLAB script.
Three scripts are available, corresponding to different control loop configurations:
- build_cl_1k.m
- build_cl_5k.m
- build_cl_10k.m

Open MATLAB and execute the script corresponding to the desired configuration:
```matlab
run('build_cl_1k.m')
```
Replace build_cl_1k.m with build_cl_5k.m or build_cl_10k.m to select a different configuration.
Each script automatically builds the corresponding Simulink model and populates the MATLAB workspace with the required variables.
Once the script has completed successfully, the model and workspace are ready for the subsequent steps.

## Step 3 - Open the HDL Workflow Advisor
Once the Simulink model has been generated and opened, launch the HDL Workflow Advisor.
This can be done in two ways:
- Right-click on the controller subsystem and select the HDL Workflow Advisor.
- Alternatively, launch the HDL Workflow Advisor from the HDL Coder tab and manually select the controller subsystem as the design under test (DUT).

Important: Make sure that the selected DUT is the controller subsystem, as only the HDL code corresponding to the control algorithm needs to be generated.

## Step 4 - Configure and Execute the HDL Workflow Advisor
Once the HDL Workflow Advisor is open and the controller subsystem is selected as the DUT, configure the workflow as follows.

### 4.1 Workflow Configuration
1. **Select the workflow:** choose `IP Core Generation`.
2. **Select the target platform:** choose `Xilinx ZCU102`.
3. **Configure Target Platform Interfaces:** assign the controller input and output ports to the `AXI-Lite` interface.
4. **Set the target frequency:** configure the target FPGA clock frequency to `100 MHz`.

### 4.2 HDL Generation
Once the configuration is complete:
1. Generate the RTL code.
2. Generate the IP Core.
The generated IP Core contains the hardware implementation of the controller and is used in the subsequent FPGA integration process.

### 4.3 FPGA Implementation and Programming
Complete the remaining steps in the HDL Workflow Advisor:
1. **Create Vivado Project:** create a new blank Vivado project when prompted.
2. **Generate Software Interface:** generate the software interface required to interact with the IP Core.
3. **Build FPGA Bitstream:** execute the FPGA build process to generate the bitstream.
4. **Program Target Device:** program the ZCU102 board with the generated bitstream.

Once the programming process is completed successfully, the FPGA is ready to run the controller.

## Step 5 - Run Monitor & Tune
Once the FPGA has been programmed, use the Monitor & Tune option in Simulink to establish the connection with the target device and start the experiment.
During execution, the configured signals and parameters are captured and transferred to MATLAB, where the collected data is made available in the MATLAB workspace for further analysis.

Once the acquisition is complete, the measured data can be processed to evaluate the temporal performance of the FPGA implementation.

# Linux PREEMPT_RT setup for FPGA comparison

## How to setup test environment

### Embedded Coder

For Linux simulation, C code is required. On Simulink run Embedded Coder and generate model C code. In this folder there is already C code for Intel x86_64, but you can generate code from Simulink for your platform.


### Install dependencies

```bash
sudo apt update
sudo apt install -y \
    build-essential bc kmod cpio flex bison \
    dwarves zstd \
    libncurses-dev libelf-dev libssl-dev libdw-dev \
    libpci-dev libnl-3-dev libnl-genl-3-dev libslang2-dev \
    libnuma-dev python3-dev python3-setuptools gettext \
    debhelper dpkg-dev fakeroot rsync wget xz-utils \
    libtraceevent-dev libtracefs-dev libpfm4-dev \
    libdebuginfod-dev systemtap-sdt-dev \
    libbabeltrace-dev libcapstone-dev llvm-dev clang \
    qemu-system-x86 libvirt-daemon-system stress-ng rt-tests
```

### Download kernel

For this project we have installed the Linux 6.18.37 kernel:

```bash
wget https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.37.tar.xz
tar -xvf linux-6.18.37.tar.xz
```

Just to be sure to avoid permission errors:

```bash
sudo chown -R $USER:$USER linux-6.18.37
```

### Apply .config file

6.18.37 kernel has built-in tool for building custom kernel. In this repo we published our `.config` file. Just copy it:

```bash
cp ./config/desktop_config linux-6.18.37/.config
cd linux-6.18.37
make olddefconfig
```

**N.B.** This config is valid with a Intel x86_64 CPU. With AMD CPU config will be different.

#### AMD CPU changes

```bash
scripts/config --enable X86_AMD_PSTATE
scripts/config --set-val X86_AMD_PSTATE_DEFAULT_MODE 3
scripts/config --module PERF_EVENTS_AMD_UNCORE
scripts/config --module SENSORS_K10TEMP
make olddefconfig
```

Clear Canonical's Debian signing keys so the build does not fail looking for Ubuntu-specific private certificates:

```bash
scripts/config --set-str SYSTEM_TRUSTED_KEYS ""
scripts/config --set-str SYSTEM_REVOCATION_KEYS ""
make olddefconfig
```

### Check flags

Intel CPU:

```bash
grep -E "CONFIG_PREEMPT_RT=|CONFIG_NO_HZ_FULL=|CONFIG_RCU_NOCB_CPU=|CONFIG_CPU_FREQ=|CONFIG_X86_INTEL_PSTATE=|CONFIG_KVM=" .config
```

Expected output:

```text
CONFIG_NO_HZ_FULL=y
CONFIG_PREEMPT_RT=y
CONFIG_RCU_NOCB_CPU=y
CONFIG_CPU_FREQ=y
CONFIG_X86_INTEL_PSTATE=y
CONFIG_KVM=m
```

AMD CPU:

```bash
grep -E "CONFIG_PREEMPT_RT=|CONFIG_NO_HZ_FULL=|CONFIG_RCU_NOCB_CPU=|CONFIG_CPU_FREQ=|CONFIG_X86_AMD_PSTATE=|CONFIG_KVM=" .config
```

Expected output:

```text
CONFIG_NO_HZ_FULL=y
CONFIG_PREEMPT_RT=y
CONFIG_RCU_NOCB_CPU=y
CONFIG_CPU_FREQ=y
CONFIG_X86_AMD_PSTATE=y
CONFIG_KVM=m
```

### Build Debian Package

```bash
make -j$(nproc) bindeb-pkg
```

Debian packages will be built in parent directory.

### Build `cpupower` and `perf`

```bash
# Build and install cpupower
cd ~/linux-6.18.37/tools/power/cpupower
make clean
make -j$(nproc)
sudo make install
sudo ldconfig

# Build and install perf
cd ~/linux-6.18.37/tools/perf
make -j$(nproc)
sudo cp perf /usr/local/bin/
```

### Install new kernel

```bash
cd ..
sudo dpkg -i linux-image-6.18.37*.deb linux-headers-6.18.37*.deb
```

Verify that the boot files (`vmlinuz-6.18.37`, `initrd.img-6.18.37`, `config-6.18.37`) have been registered in `/boot`:

```bash
ls -lh /boot/*6.18.37*
```

### Configure GRUB

```bash
sudo nano /etc/default/grub
```

Update the timeout settings:
```text
GRUB_DEFAULT=0
GRUB_TIMEOUT_STYLE=menu
GRUB_TIMEOUT=5
```

Apply the GRUB configuration and reboot:

```bash
sudo update-grub
sudo reboot
```

### Verify the Active Kernel Post-Boot
After rebooting (select **Advanced options for Ubuntu** $\to$ **Linux 6.18.37** if it is not the first entry), open a terminal and verify the kernel version, preemption status, and `cpupower` driver:

```bash
uname -a
# Must show: 6.18.37 ... SMP PREEMPT_RT

cpupower frequency-info
sudo cpupower frequency-set -g performance
```

## Controller test

### Standard PREEMPT_RT

1. **GRUB boot parameters** (`/etc/default/grub`):
   ```text
   GRUB_CMDLINE_LINUX_DEFAULT="quiet splash processor.max_cstate=1 intel_idle.max_cstate=1 idle=poll"
   ```
   Apply and reboot: `sudo update-grub && sudo reboot`.

2. **Runtime execution**:
   ```bash
   sudo cpupower frequency-set -g performance
   gcc -O2 -IMPC_DUT_ert_rtw main_rt.c rt_metrics.c MPC_DUT_ert_rtw/MPC_DUT.c -o main_rt -lm
   sudo chrt -f 98 taskset -c 3 ./main_rt 10000 20000 metrics.csv  ## Example at 10 kHz with 20000 samples (2 seconds)
   ```

### PREEMPT_RT + CPU Isolation

> [!NOTE]
> This settings are for my CPU (11th Gen Intel Core i5-1135G7 @ 2.40GHz). Adapt this changes on your hardware.

1. **GRUB boot parameters (`/etc/default/grub`):**
   Edit `/etc/default/grub` and update `GRUB_CMDLINE_LINUX_DEFAULT`:
   ```text
   GRUB_CMDLINE_LINUX_DEFAULT="quiet splash isolcpus=managed_irq,domain,3,7 nohz_full=3,7 rcu_nocbs=3,7 irqaffinity=0-2,4-6 processor.max_cstate=1 intel_idle.max_cstate=1 idle=poll clocksource=tsc tsc=reliable nosoftlockup"
   ```
   *Parameter breakdown:*
   - `isolcpus=managed_irq,domain,3,7`: Removes physical Core 3 (both logical CPU 3 and sibling CPU 7) from the SMP scheduler balancing domain.
   - `nohz_full=3,7`: Disables periodic kernel timer ticks on CPUs 3 and 7 when only one runnable task is active.
   - `rcu_nocbs=3,7`: Offloads RCU callbacks from CPUs 3 and 7 to non-isolated cores (`0-2,4-6`).
   - `irqaffinity=0-2,4-6`: Forces default hardware interrupt routing to non-isolated logical cores.
   - `processor.max_cstate=1 intel_idle.max_cstate=1 idle=poll`: Locks CPU core C-states to $C_1$, eliminating wake-up latency penalties.
   - `clocksource=tsc tsc=reliable`: Uses x86 Time Stamp Counter as the reliable low-overhead clock source.

   Apply changes and reboot:
   ```bash
   sudo update-grub
   sudo reboot
   ```

   *(Alternative option: if you prefer disabling SMT completely at boot, add `nosmt` to GRUB: `GRUB_CMDLINE_LINUX_DEFAULT="quiet splash nosmt isolcpus=managed_irq,domain,3 nohz_full=3 rcu_nocbs=3 irqaffinity=0-2 ..."`. This deactivates CPUs 4–7 at boot, leaving 4 physical cores 0–3 active).*
2. **Verify isolation and shield interrupts at runtime:**
   Execute the automated configuration script provided in the repository:
   ```bash
   sudo ./config/setup_isolation_cpu3.sh
   ```
3. **Run control loop:**
    ```bash
   sudo cpupower frequency-set -g performance
   gcc -O2 -IMPC_DUT_ert_rtw main_rt.c rt_metrics.c MPC_DUT_ert_rtw/MPC_DUT.c -o main_rt -lm
   sudo chrt -f 98 taskset -c 3 ./main_rt 10000 20000 metrics.csv
    ```

### PREEMPT_RT + CPU Isolation + KVM Noisy Neighbor
In this configuration, a KVM virtual machine is pinned to non-isolated cores (`1, 2, 5, 6`) to generate severe memory bus and cache contention.

1. **Boot & runtime base:**
   Use the exact same GRUB boot parameters and run [`config/setup_isolation_cpu3.sh`] as in **Configuration 2**.

2. **Provision the Ubuntu KVM guest image (`setup-guest.sh`):**
   Before launching the guest VM for the first time, execute the automated provisioning script located in `config/`:
   ```bash
   ./config/setup-guest.sh
   ```
   This script setup an Ubuntu guest VM on QEMU/KVM.

3. **Launch KVM guest pinned to non-isolated cores (cores 1, 2, 5, 6):**
   Start the Guest VM using QEMU/KVM, strictly confining its vCPUs to non-isolated cores 1 and 2 (logical CPUs `1, 2, 5, 6`) via `taskset`, pointing to the disk image `config/ubuntu-guest.qcow2`:
   ```bash
   sudo taskset -c 1,2,5,6 qemu-system-x86_64 \
       -enable-kvm \
       -cpu host \
       -smp cores=4,threads=1 \
       -m 4096 \
       -drive file=config/ubuntu-guest.qcow2,format=qcow2 \
       -net nic -net user,hostfwd=tcp::2222-:22 \
       -nographic
   ```
   *(To exit QEMU from `-nographic` console at any time, press `Ctrl+A` then `X`, or run `sudo poweroff` from within the guest).*

4. **Execute the noisy neighbor workload (`stress-ng`):**
   Log into the KVM guest (either directly via the QEMU terminal with username `ubuntu` / password `ubuntu`, or via SSH: `ssh -p 2222 ubuntu@localhost`) and launch `stress-ng` to thrash the shared L3 cache and saturate the memory controller:
   ```bash
   stress-ng --cpu 4 --cpu-method matrixprod \
             --vm 4 --vm-bytes 80% --vm-method all \
             --cache 4 --cache-level 3 \
             --timeout 0
   ```

5. **Run control loop:**
   ```bash
   sudo cpupower frequency-set -g performance
   gcc -O2 -IMPC_DUT_ert_rtw main_rt.c rt_metrics.c MPC_DUT_ert_rtw/MPC_DUT.c -o main_rt -lm
   sudo chrt -f 98 taskset -c 3 ./main_rt 10000 20000 metrics.csv  ```

### PREEMPT_RT + CPU Isolation + KVM Noisy Neighbor + MemGuard

In this configuration a kernel module named **MemGuard** was loaded into the host kernel.

1. **Verify hardware PMU events**
   ```bash
   sudo perf stat -e cache-misses,instructions,cycles -a sleep 1
   ```
2. **Download and build kernel module**
   ```bash
   git clone [https://github.com/heechul/memguard.git](https://github.com/heechul/memguard.git)
   cd ~/memguard
   make -C /lib/modules/$(uname -r)/build M=$(pwd) modules
   ```   
3. **Check CPU 7 is online**
   ```bash
   echo 1 | sudo tee /sys/devices/system/cpu/cpu7/online > /dev/null 2>&1 || true
   ```
4. **Load kernel module and assign bandwidth**
   ```bash
   # Load MemGuard module
   sudo insmod memguard.ko

   # Inspect current status and regulation period (default: 1000 us)
   cat /sys/kernel/debug/memguard/read_limit
   cat /sys/kernel/debug/memguard/write_limit

   # Bandwidth assignment:
   # CPU 0 (Non-isolated)       : 200 MB/s
   # CPU 1 (KVM Interference)   : 200 MB/s
   # CPU 2 (KVM Interference)   : 200 MB/s
   # CPU 3 (Real-Time Control)  : 10000 MB/s (Unthrottled)
   # CPU 4 (Non-isolated)       : 200 MB/s
   # CPU 5 (KVM Interference)   : 200 MB/s
   # CPU 6 (KVM Interference)   : 200 MB/s
   # CPU 7 (Sibling / Parked)   : 100 MB/s (Minimal valid quota; 0 tasks scheduled)
   echo "200 200 200 10000 200 200 200 100" | sudo tee /sys/kernel/debug/memguard/read_limit
   echo "200 200 200 10000 200 200 200 100" | sudo tee /sys/kernel/debug/memguard/write_limit
   ```
5. **Run control loop**
   ```bash
   sudo cpupower frequency-set -g performance
   gcc -O2 -IMPC_DUT_ert_rtw main_rt.c rt_metrics.c MPC_DUT_ert_rtw/MPC_DUT.c -o main_rt -lm
   sudo chrt -f 98 taskset -c 3 ./main_rt 10000 20000 metrics.csv
   ```
