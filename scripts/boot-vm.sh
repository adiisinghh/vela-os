#!/usr/bin/env bash
# Boot a Vela OS disk image in QEMU (BIOS or UEFI, serial console).
# Usage: sudo ./scripts/boot-vm.sh [--uefi] [--gui] [--ram 4096] [--ssh-port 2222]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMG="$ROOT/images/vela-0.1.0.img.raw.zst"
RAM=4096
UEFI=0
GUI=0
SSH_PORT=2222

while [ $# -gt 0 ]; do
    case "$1" in
        --image) IMG="$2"; shift 2 ;;
        --uefi) UEFI=1; shift ;;
        --gui) GUI=1; shift ;;
        --ram) RAM="$2"; shift 2 ;;
        --ssh-port) SSH_PORT="$2"; shift 2 ;;
        *) echo "unknown option: $1" >&2; exit 2 ;;
    esac
done

[ -f "$IMG" ] || { echo "image not found: $IMG" >&2; exit 1; }

RAW="/var/tmp/vela-build/boot.img.raw"
mkdir -p "$(dirname "$RAW")"
if [[ "$IMG" == *.zst ]]; then
    echo "[vela] decompressing $IMG -> $RAW"
    zstd -q -f -d "$IMG" -o "$RAW"
else
    RAW="$IMG"
fi

QEMU_ARGS=(
    -m "$RAM"
    -smp 4
    -drive "file=$RAW,format=raw,if=virtio"
    -netdev "user,id=net0,hostfwd=tcp::${SSH_PORT}-:22"
    -device virtio-net-pci,netdev=net0
    -serial mon:stdio
    -no-reboot
)

if [ "$UEFI" -eq 1 ]; then
    OVMF=""
    for f in /usr/share/OVMF/OVMF_CODE_4M.fd /usr/share/OVMF/OVMF_CODE.fd /usr/share/qemu/OVMF.fd; do
        [ -f "$f" ] && OVMF="$f" && break
    done
    [ -n "$OVMF" ] || { echo "OVMF firmware not found" >&2; exit 1; }
    QEMU_ARGS+=(-bios "$OVMF")
fi

if [ "$GUI" -eq 1 ]; then
    QEMU_ARGS+=(-display gtk -device virtio-gpu-pci)
else
    QEMU_ARGS+=(-display none)
fi

if [ -w /dev/kvm ]; then
    QEMU_ARGS+=(-enable-kvm -cpu host)
else
    echo "[vela] /dev/kvm unavailable; using TCG (-cpu max), boot will be slower"
    QEMU_ARGS+=(-cpu max)
fi

echo "[vela] booting $(basename "$RAW") (uefi=$UEFI, ram=${RAM}M, ssh=localhost:$SSH_PORT)"
exec qemu-system-x86_64 "${QEMU_ARGS[@]}"
