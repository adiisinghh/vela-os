#!/usr/bin/env bash
# Write the Vela OS disk image to a target block device. DESTROYS ALL DATA on it.
# Usage: sudo ./scripts/install-to-disk.sh /dev/sdX
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DISK="${1:-}"
IMG="${2:-$ROOT/images/vela-0.1.0.img.raw.zst}"

if [ -z "$DISK" ]; then
    echo "usage: sudo $0 <target-disk> [image]" >&2
    echo "example: sudo $0 /dev/sdb" >&2
    exit 2
fi
[ -b "$DISK" ] || { echo "$DISK is not a block device" >&2; exit 1; }
[ -f "$IMG" ] || { echo "image missing: $IMG" >&2; exit 1; }

# Refuse to clobber the running system's disk.
ROOT_DEV=$(findmnt -no SOURCE / | sed -E 's|[0-9]+$||')
case "$ROOT_DEV" in
    /dev/nvme*n*p*) ROOT_DISK="${ROOT_DEV%p*}" ;;
    /dev/mmcblk*)   ROOT_DISK="${ROOT_DEV%p*}" ;;
    *)              ROOT_DISK="${ROOT_DEV%[0-9]*}" ;;
esac
if [ "$DISK" = "$ROOT_DISK" ]; then
    echo "REFUSING to overwrite the host root disk ($ROOT_DISK)" >&2
    exit 1
fi

echo "WARNING: this will ERASE all data on $DISK"
read -r -p "Type 'erase $DISK' to continue: " confirm
[ "$confirm" = "erase $DISK" ] || { echo "aborted"; exit 1; }

echo "[vela] writing $IMG -> $DISK"
if [[ "$IMG" == *.zst ]]; then
    zstd -dc "$IMG" > "$DISK"
else
    dd if="$IMG" of="$DISK" bs=4M status=progress conv=fsync
fi
sync
echo "[vela] done. Boot $DISK with GRUB (UEFI or BIOS) and log in as vela/vela."
