# Vela OS — Vision

Vela OS takes the FlowOS component philosophy — a rolling Arch base, a
Quickshell-driven desktop, two window-management tiers, and full app
compatibility (Windows, Android, Mac preview) — and rebuilds it as our own
independent, auditable distribution.

## Laws

1. **Built from source-known open source.** Every component is a named upstream
   project with a known SPDX license. We do not copy proprietary blobs or
   redistribute binaries without tracking their licenses.
2. **Two tiers, one shell.** The same Vela Quickshell shell runs on the full
   KDE/KWin desktop and on the light labwc/sway desktops. Hardware that cannot
   comfortably run Plasma still gets a complete Vela desktop.
3. **The user chooses at login.** `vela-greeter` lists every session; no desktop is
   forced, and the user can switch WMs without reinstalling.
4. **Compatibility is modular.** Wine, GE-Proton/umu, Waydroid, and Darling are
   installed and configurable through one tool (`vela-compat`), with heavy or
   preview layers opt-in.

## Scope of this first release (0.1.0 "Aurora")

- Bootable, GRUB-installed Arch disk image (BIOS + UEFI UKI), verified in QEMU.
- All components from the FlowOS table wired into the build, with AUR effects
  and umu-launcher baked in, and GE-Proton + Darling available via `vela-compat`.
- Original Quickshell shell (top bar, launcher, quick settings, power menu).
- Full license/component inventory and reproducible scripts.
