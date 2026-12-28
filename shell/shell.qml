// Vela OS desktop shell — Quickshell 0.3.2 (LGPL-3.0)
// Runs on both full (KWin) and light (labwc / sway) Wayland sessions.
import Quickshell
import QtQuick

Scope {
    id: velaShell

    TopBar {}
    Launcher {}
    QuickSettings {}
    PowerMenu {}
}
