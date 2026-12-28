# License compliance notes

Vela OS is an independent distribution assembled from GPL/LGPL/BSD/MIT
open-source components. This file records what we must preserve when sharing
the image or source tree.

## Our code

- `shell/*.qml`, `overlay/usr/local/bin/vela-*`, `mkosi.*`, `scripts/*`,
  `config/*`: **LGPL-3.0** (see `LICENSE`).
- Documentation: **CC-BY-SA-4.0**.

## Bundled components (summary)

| License family | Components | Obligation when distributing an image |
|---|---|---|
| GPL-2.0 | Linux kernel, GRUB, labwc | Provide corresponding source / written offer; keep kernel module license macros intact |
| GPL-2.0-or-later / LGPL | KDE Plasma, KWin, Qt libraries | Keep license texts in `/usr/share/licenses/`; allow relinking of LGPL libraries |
| LGPL-3.0 | Quickshell, Vela shell | Ship our QML sources + license; keep Quickshell unmodified or publish modifications |
| GPL-3.0 | KDE-Rounded-Corners, Better Blur DX, umu-launcher, Waydroid, Darling (opt-in), greetd-tuigreet-git | Ship corresponding source of modified AUR packages; license texts in image |
| LGPL-2.1-or-later | Wine | Preserve Wine license notices |
| BSD-3-Clause | GE-Proton (opt-in; `proton-ge-custom-bin`) | Retain BSD notice; bundled third-party parts (Wine, DXVK, VKD3D, ffmpeg, etc.) keep their own licenses |
| MIT | sway, greetd, wlroots-based utilities | Retain copyright and permission notice |

## Practical checks

1. `/usr/share/licenses/` in the built image contains upstream license files
   (Arch `licenses` package + per-package directories).
2. `docs/COMPONENTS.md` lists the exact upstream project and SPDX identifier
   for every FlowOS-table component.
3. Optional heavy/proprietary-adjacent layers (GE-Proton, Darling) are not
   baked into the default image; they are installed explicitly by the user via
   `vela-compat`, so the base image's license surface stays small.
4. The demo password `vela` is for the test image only; change it before
   distributing an image publicly.

This is an engineering inventory, not legal advice; verify licenses of any
additional packages you install before redistribution.
