# Components, licenses and upstream references

This table maps the FlowOS component list onto Vela OS and records how each
component is obtained and its upstream license. Licenses are those declared by
the upstream projects; verify against the installed package metadata
(`/usr/share/licenses/<pkg>/`) before any redistribution.

| Component | Role in Vela OS | Source | Upstream license |
|---|---|---|---|
| Linux kernel | Core kernel (`linux` 7.x) | Arch `[core]` `linux`; config reference: FlowOS `kernel-config` | GPL-2.0 |
| Arch Linux packages | Base system and most programs | Arch `[core]`, `[extra]`, `[multilib]` | Each package's own license |
| KDE Plasma + KWin | Full desktop libs and window manager (`plasma-desktop`, `kwin`) | Arch `[extra]` | GPL-2.0-or-later / LGPL (varies by subpackage) |
| Qt | Draws the Vela shell and KDE apps (`qt6-base`, `qt6-declarative`, `qt6-svg`, `qt6-wayland`) | Arch `[extra]` | LGPL-3.0 |
| Quickshell | Runs the Vela desktop shell (`quickshell` 0.3.2) | Arch `[extra]`; upstream `quickshell-mirror/quickshell` | LGPL-3.0 |
| labwc | Light stacking Wayland compositor | Arch `[extra]` | GPL-2.0 |
| sway | Light tiling Wayland compositor | Arch `[extra]` | MIT |
| KDE-Rounded-Corners | Rounded window corners under KWin (`kwin-effect-rounded-corners`) | AUR; `kde-rounded-corners` upstream | GPL-3.0 |
| Better Blur DX | Blur behind windows/panels (`kwin-effects-better-blur-dx`) | AUR; Better Blur DX upstream | GPL-3.0 |
| GRUB | Start-up menu, BIOS + UEFI | Arch `[core]` `grub`; FlowOS also uses `TsunamiBoot` | GPL-3.0 |
| Wine | Runs Windows apps (`wine`, 32-bit runtime via `[multilib]`, opt-in via `vela-compat install wine`) | Arch `[extra]`/`[multilib]` | LGPL-2.1-or-later |
| Proton (GE-Proton) | Valve Wine-based runtime with GE patches (`proton-ge-custom-bin`, optional) | AUR / GloriousEggroll releases | BSD-3-Clause; bundled parts keep their own licenses |
| umu-launcher | Starts Windows apps with Proton outside Steam (`umu-launcher-git`, opt-in via `vela-compat install proton`) | AUR / Open-Wine-Components | GPL-3.0 |
| Waydroid | Runs Android apps in a container (`waydroid`) | Arch `[extra]` | GPL-3.0 |
| Darling | Runs Mac apps (preview, off by default: `darling-bin`) | AUR / Darling upstream | GPL-3.0 |

## Additional open-source references used

| Project | Role | License |
|---|---|---|
| greetd + Vela greeter | Login daemon + original curses session chooser (`vela-greeter`) | MIT (greetd), LGPL-3.0 (our greeter) |
| NetworkManager, PipeWire, WirePlumber, UPower, polkit, systemd | Networking, audio, power, auth, init | GPL-2.0 / LGPL-2.1 (per project) |
| SDDM | Installed KDE display manager (not active by default; greetd is used) | GPL-2.0 |
| wofi, foot, grim, slurp, wl-clipboard | Light-desktop utilities | MIT / GPL-3.0 (per project) |
| FlowOS-Development-Team repos | Design reference for an independently built Arch-like OS: `flowos-initramfs`, `flowos-rootfs`, `kernel-config`, `gpkg`, `switchroot_flowos_init`, `TsunamiBoot`, `fnix` | GPL-3.0 (mostly), NOASSERTION for kernel tree |
| Archiso (`mkinitcpio` live hooks) | Reference for live ISO construction | GPL-3.0 |

## Vela OS original code

| Path | Purpose | License |
|---|---|---|
| `shell/*.qml` | Vela Quickshell desktop shell | LGPL-3.0 |
| `overlay/usr/local/bin/vela-*` | Session, compatibility, AUR and doctor helpers | LGPL-3.0 |
| `mkosi.*`, `scripts/*`, `config/*` | Build system and OS configuration | LGPL-3.0 |
| `docs/*`, `README.md` | Documentation | CC-BY-SA-4.0 |
