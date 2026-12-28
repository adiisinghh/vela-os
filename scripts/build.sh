#!/usr/bin/env bash
# Vela OS build entry point: sync shell/configs into overlay, run mkosi,
# copy the compressed bootable disk image into images/.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck disable=SC1091
. "$ROOT/config/identity.conf"

"$ROOT/scripts/doctor.sh"

echo "[vela] syncing shell and AUR manifest into overlay"
mkdir -p "$ROOT/overlay/usr/share/vela/shell" "$ROOT/overlay/etc/vela" "$ROOT/images"
cp "$ROOT"/shell/*.qml "$ROOT/overlay/usr/share/vela/shell/"
cp "$ROOT/config/packages-aur.txt" "$ROOT/overlay/etc/vela/packages-aur.txt"
chmod 755 "$ROOT"/overlay/usr/local/bin/* "$ROOT"/mkosi.postinst.chroot "$ROOT"/mkosi.finalize.chroot

echo "[vela] building $OS_NAME $OS_VERSION with mkosi"
sudo mkosi -C "$ROOT" --force build

OUT="/var/tmp/vela-build/out"
if [ -f "$OUT/vela.img.raw.zst" ]; then
    cp -f "$OUT/vela.img.raw.zst" "$ROOT/images/$OS_ID-$OS_VERSION.img.raw.zst"
    echo "[vela] image: $ROOT/images/$OS_ID-$OS_VERSION.img.raw.zst"
elif [ -f "$OUT/vela.img.raw" ]; then
    cp -f "$OUT/vela.img.raw" "$ROOT/images/$OS_ID-$OS_VERSION.img.raw"
    echo "[vela] image: $ROOT/images/$OS_ID-$OS_VERSION.img.raw"
else
    echo "[vela] ERROR: no disk image produced in $OUT" >&2
    exit 1
fi

echo "[vela] build complete. Boot test: sudo ./scripts/boot-vm.sh"
