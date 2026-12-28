#!/usr/bin/env bash
# Inspect a Vela OS raw disk image without booting it (mounts rootfs read-only).
set -euo pipefail
RAW="${1:-/var/tmp/vela-build/boot.img.raw}"
MNT="/var/tmp/vela-inspect"

[ -f "$RAW" ] || { echo "raw image not found: $RAW" >&2; exit 1; }
mkdir -p "$MNT"

# Find the root partition (largest ext4/xfs/btrfs partition in the GPT).
PART_JSON=$(sfdisk --json "$RAW")
START=$(echo "$PART_JSON" | jq -r '[.partitiontable.partitions[] | select(.type != "C12A7328-F81F-11D2-BA4B-00A0C93EC93B" and .type != "21686148-6449-6E6F-744E-656564454649")] | max_by(.size) | .start')
[ -n "$START" ] && [ "$START" != "null" ] || { echo "could not locate root partition" >&2; exit 1; }
OFFSET=$((START * 512))
echo "[vela] mounting root partition at offset $OFFSET"
mount -o "loop,ro,offset=$OFFSET" "$RAW" "$MNT"
trap 'umount "$MNT" 2>/dev/null || true' EXIT

echo "[vela] /etc/os-release:"
cat "$MNT/etc/os-release"
echo "[vela] key paths:"
for p in etc/greetd/config.toml usr/share/vela/shell/shell.qml usr/share/wayland-sessions/vela-full.desktop usr/local/bin/vela-session usr/bin/quickshell usr/bin/kwin_wayland usr/bin/labwc usr/bin/sway usr/bin/wine usr/bin/umu-run usr/bin/waydroid boot/grub/grub.cfg; do
    if [ -e "$MNT/$p" ]; then printf '  [ OK ] /%s\n' "$p"; else printf '  [MISS] /%s\n' "$p"; fi
done
echo "[vela] installed packages (selected):"
for pkg in quickshell plasma-desktop kwin labwc sway wine waydroid greetd umu-launcher-git kwin-effect-rounded-corners kwin-effects-better-blur-dx; do
    grep -rq "^%NAME=${pkg}$" "$MNT/var/lib/pacman/local" 2>/dev/null && printf '  [ OK ] %s\n' "$pkg" || printf '  [MISS] %s\n' "$pkg"
done
