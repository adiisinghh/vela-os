# Vela OS

**Vela OS ("Aurora") is an Arch Linux–based desktop operating system built from
the open-source component stack pioneered by FlowOS**, with an original
Quickshell desktop shell and two desktop modes selectable at login.

| Mode | Window manager | Shell | Character |
|---|---|---|---|
| **Full** | KDE KWin (Plasma 6 stack) | Vela Quickshell | Rounded corners, Better Blur DX, KDE apps/portals |
| **Light — labwc** | labwc | Vela Quickshell | Low RAM, stacking Wayland, OpenBox-style |
| **Light — sway** | sway | Vela Quickshell | Tiling Wayland, keyboard-driven |
| **KDE Plasma** | KWin + plasmashell | Plasma | Upstream KDE session (also installed) |

Compatibility layers: **Wine**, **GE-Proton + umu-launcher**, **Waydroid**, and
**Darling** (preview, off by default).

## Quick start

```bash
./scripts/doctor.sh                  # host build tools
sudo ./scripts/build.sh              # builds images/vela-0.1.0.img.raw.zst
sudo ./scripts/inspect-image.sh      # static checks on the built image
sudo ./scripts/boot-vm.sh            # QEMU boot test (BIOS)
sudo ./scripts/boot-vm.sh --uefi     # QEMU boot test (UEFI / OVMF)
```

Login in the VM or on hardware with `vela` / `vela` (demo password — change it
immediately with `passwd`). `vela-greeter` presents a menu to pick a desktop session.

Once booted:

```bash
vela-doctor                          # system self-check
vela-compat status                   # compatibility layers
sudo vela-compat install proton      # add GE-Proton + umu-launcher
sudo vela-compat install darling     # optional macOS preview
```

## How it is made

```
Arch Linux official repos (core/extra/multilib) + selected AUR packages
        │  mkosi 25 → GRUB disk image (BIOS + UEFI UKI)
        ▼
overlay/  (greetd, sessions, pacman.conf, configs, helpers)
        │
shell/    (original Vela Quickshell QML shell, LGPL-3.0)
        ▼
images/vela-0.1.0.img.raw.zst  →  QEMU test  →  bare metal
```

- **Base:** Arch Linux rolling, Linux kernel, GRUB (BIOS + UEFI).
- **Upstream references:** [FlowOS-Development-Team](https://github.com/FlowOS-Development-Team)
  (`flowos-initramfs`, `flowos-rootfs`, `kernel-config`, `gpkg`, `TsunamiBoot`),
  [Quickshell](https://quickshell.org/), KDE Plasma, labwc, sway, Wine, Proton,
  umu-launcher, Waydroid, Darling. This is an independent build, not a fork of
  FlowOS's binaries.
- **License transparency:** see [docs/COMPONENTS.md](docs/COMPONENTS.md) and
  [docs/LICENSES.md](docs/LICENSES.md). Our own code is LGPL-3.0.
- **Contributor:** Director SentArc Labs — see [CONTRIBUTORS.md](CONTRIBUTORS.md).

## Docs

| File | Contents |
|---|---|
| [docs/VISION.md](docs/VISION.md) | goals, design laws, what "ours" means |
| [docs/COMPONENTS.md](docs/COMPONENTS.md) | every component, license, upstream reference |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | boot flow, session flow, shell layout |
| [docs/BUILD.md](docs/BUILD.md) | exact build, VM test and install commands |
| [docs/LICENSES.md](docs/LICENSES.md) | redistribution and copyleft obligations |
