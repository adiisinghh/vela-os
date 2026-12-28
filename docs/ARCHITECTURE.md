# Architecture

## Build-time flow

```
config/identity.conf
        │
scripts/build.sh
  ├─ sync shell/*.qml        → overlay/usr/share/vela/shell/
  ├─ sync packages-aur.txt   → overlay/etc/vela/packages-aur.txt
  ├─ scripts/doctor.sh       (host tool check)
  └─ sudo mkosi -C . --force build
        ├─ pacstrap-style Arch bootstrap (core + extra)
        ├─ ExtraTrees=overlay (pacman.conf, greetd, sessions, helpers, skel)
        ├─ mkosi.postinst.chroot
        │     ├─ refresh archlinux-keyring, restore SigLevel=Required
        │     ├─ enable [multilib], install 32-bit libs
        │     ├─ create vela user (uid 1000, wheel), copy skel
        │     ├─ vela-aur → tuigreet, rounded corners, Better Blur DX, umu
        │     ├─ enable greetd/NetworkManager/PipeWire-adjacent services
        │     └─ mkinitcpio -P
        └─ mkosi.finalize.chroot (os-release, hostname, issue)
        │
        ▼
/var/tmp/vela-build/out/vela.img.raw.zst
  → images/vela-0.1.0.img.raw.zst
```

mkosi installs **GRUB for both BIOS and UEFI** and emits a split UKI (`*.efi`,
`*.vmlinuz`, `*.initrd`) for UEFI firmware.

## Boot + login flow

```
GRUB (BIOS or UEFI)
  → Linux + initramfs (mkinitcpio)
  → systemd → greetd on vt1 → tuigreet
      F3 session menu:
        [1] Vela (Full — KWin + Quickshell)
        [2] Vela (Light — labwc + Quickshell)
        [3] Vela (Light — sway + Quickshell)
        [4] Plasma (upstream KDE)
  → /usr/local/bin/vela-session <mode> [wm]
      ├─ export WAYLAND_DISPLAY, XDG_CURRENT_DESKTOP=VELA, VELA_MODE
      ├─ launch vela-shell-wait &  (polls for compositor socket)
      ├─ launch polkit authentication agent
      └─ exec kwin_wayland --xwayland | labwc | sway
            → socket appears → exec qs -c vela
                  → TopBar (per-screen PanelWindow)
                  → Launcher / QuickSettings / PowerMenu (FloatingWindow)
```

## Shell layout (`shell/`)

- `shell.qml` — root `Scope` instantiating all shell components.
- `Theme.qml` — singleton palette, radius, bar height, font size.
- `VelaState.qml` — singleton polling `SystemClock`, `pactl`, `nmcli`,
  sysfs battery, `brightnessctl`, `rfkill`; action functions for audio,
  network, brightness and app launching. External commands use fork+exec with
  fixed arrays (no interpolated shell strings from user input).
- `OverlayState.qml` — singleton coordinating which overlay is open.
- `TopBar.qml` — `Variants` over `Quickshell.screens`, one `PanelWindow` per
  monitor: brand/launcher button, mode chip, hostname/kernel, status cluster,
  clock, power button.
- `Launcher.qml` — filterable app/command launcher.
- `QuickSettings.qml` — Wi-Fi/Bluetooth toggles, volume/brightness sliders.
- `PowerMenu.qml` — lock, log out, reboot, shut down.
- `ToggleChip.qml`, `PowerAction.qml` — reusable QML controls.

## Compatibility layers

- **Wine** baked in from Arch `[extra]` with `[multilib]` 32-bit runtime;
  `vela-compat install wine` creates a default prefix.
- **GE-Proton + umu-launcher**: `umu-launcher-git` baked in from AUR;
  `vela-compat install proton` adds `proton-ge-custom-bin`.
- **Waydroid** baked in from Arch `[extra]`, container service disabled until
  `vela-waydroid init` verifies binder/ashmem kernel support.
- **Darling** off by default; `vela-compat install darling` installs the
  preview `darling-bin` AUR package.
