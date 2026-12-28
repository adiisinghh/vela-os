# Building, testing and installing Vela OS

## Host requirements

Debian/Ubuntu host with: `sudo`, `mkosi` ≥ 25, `pacman-package-manager`,
`archlinux-keyring`, `makepkg`, `xorriso`, `grub-common`, `grub-efi-amd64-bin`,
`grub-pc-bin`, `mtools`, `dosfstools`, `squashfs-tools`, `zstd`, `curl`, `jq`,
`qemu-system-x86_64`. Run `./scripts/doctor.sh` to verify.

On this machine those were installed with:

```bash
sudo apt-get update
sudo apt-get install -y pacman-package-manager archlinux-keyring makepkg \
  xorriso grub-common grub-efi-amd64-bin grub-pc-bin mtools dosfstools \
  ovmf zstd python3-virt-firmware
```

Space: ~6 GiB free in `/var/tmp` for the uncompressed workspace and ~2–3 GiB
in `images/` for the zstd-compressed disk image. Outbound internet to
`geo.mirror.pkgbuild.com` and `aur.archlinux.org` is required.

## Build

```bash
cd /data/workspace/vela-os
sudo ./scripts/build.sh
```

`build.sh` syncs `shell/` and `config/packages-aur.txt` into `overlay/`, runs
`scripts/doctor.sh`, invokes `sudo mkosi -C . --force build`, and copies the
result to `images/vela-0.1.0.img.raw.zst`.

Build artifacts on the host: `/var/tmp/vela-build/out/` (compressed disk image,
split UKI `*.efi`, `*.vmlinuz`, `*.initrd`).

## Inspect without booting

```bash
sudo ./scripts/inspect-image.sh /var/tmp/vela-build/boot.img.raw
```

## QEMU boot test

```bash
sudo ./scripts/boot-vm.sh             # BIOS boot, serial console
sudo ./scripts/boot-vm.sh --uefi      # UEFI boot via OVMF
sudo ./scripts/boot-vm.sh --gui       # graphical window on DISPLAY
```

The VM forwards host port 2222 → guest SSH. Log in as `vela` / `vela`, then:

```bash
vela-doctor
vela-compat status
loginctl        # verify the active Wayland session
```

To test the graphical session, boot with `--gui` (or attach VNC) and pick a
session in `tuigreet` with **F3**.

## Installing to physical hardware

```bash
sudo zstd -dc images/vela-0.1.0.img.raw.zst > /dev/sdX   # DESTROYS /dev/sdX
```

Or use `sudo ./scripts/install-to-disk.sh /dev/sdX`, which refuses to write to
the host's root disk. Then boot with GRUB (UEFI or BIOS). Change the demo
password immediately: `passwd`.

## Customizing

- Identity (name, ID, version): `config/identity.conf`
- Official packages: `mkosi.conf.d/10-packages.conf`
- AUR packages baked into image: `config/packages-aur.txt`
- Optional compat layers: `config/packages-optional.txt`
- Shell QML: `shell/` (live-reloaded by Quickshell on file save)
- Desktop/session configs and helpers: `overlay/`
