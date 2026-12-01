#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="ubuntu-guest.qcow2"
SEED_IMAGE="seed.img"
CLOUD_IMG_URL="https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"

echo "==> [1/5] Checking and installing dependencies..."
if ! command -v cloud-localds >/dev/null 2>&1 || ! command -v qemu-img >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y qemu-utils cloud-image-utils wget
fi

echo "==> [2/5] Downloading Ubuntu 22.04 Cloud Image..."
wget -q --show-progress "$CLOUD_IMG_URL" -O "$IMAGE_NAME"

echo "==> [3/5] Expanding virtual disk (+18G)..."
qemu-img resize "$IMAGE_NAME" +18G

echo "==> [4/5] Generating cloud-init configuration image..."
cat << 'EOF' > user-data
#cloud-config
users:
  - name: ubuntu
    sudo: ALL=(ALL) NOPASSWD:ALL
    groups: users, admin
    home: /home/ubuntu
    shell: /bin/bash
    lock_passwd: false
chpasswd:
  list: |
    ubuntu:ubuntu
  expire: false
ssh_pwauth: true

# Automatically shuts down the VM at the end of the initial provisioning boot
power_state:
  delay: now
  mode: poweroff
  message: "Provisioning complete. Shutting down..."
  timeout: 30
  condition: true
EOF

cloud-localds "$SEED_IMAGE" user-data

echo "==> [5/5] Starting temporary VM for initialization (will power off automatically)..."
sudo qemu-system-x86_64 \
    -enable-kvm \
    -cpu host \
    -smp cores=4,threads=1 \
    -m 4096 \
    -drive file="$IMAGE_NAME",format=qcow2 \
    -drive file="$SEED_IMAGE",format=raw \
    -net nic -net user \
    -nographic

echo "==> Cleaning up temporary provisioning files..."
rm -f user-data "$SEED_IMAGE"

echo "=================================================================="
echo " Completed! The file '$IMAGE_NAME' is ready."
echo " Configured credentials -> User: ubuntu | Password: ubuntu"
echo "=================================================================="
