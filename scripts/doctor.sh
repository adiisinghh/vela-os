#!/usr/bin/env bash
# Host pre-flight check for building Vela OS.
set -uo pipefail
fail=0
for c in sudo mkosi pacman makepkg xorriso grub-mkrescue mksquashfs zstd qemu-system-x86_64 curl tar git jq; do
    if command -v "$c" >/dev/null 2>&1; then
        printf '  [ OK ] %s\n' "$c"
    else
        printf '  [FAIL] %s missing\n' "$c"
        fail=$((fail+1))
    fi
done
avail=$(df -Pk /var/tmp | awk 'NR==2 {printf "%.1f", $4/1024/1024}')
echo "  free space in /var/tmp (build workspace): ${avail} GiB"
echo "[doctor] $fail missing tool(s)"
exit $((fail > 0))
