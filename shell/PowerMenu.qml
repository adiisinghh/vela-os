import Quickshell
import QtQuick

FloatingWindow {
    visible: OverlayState.powerVisible
    width: 260
    height: 250
    color: Theme.surface
    title: "Vela Power"

    Rectangle {
        anchors.fill: parent
        color: Theme.surface
        radius: Theme.radius

        Column {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 10

            Text { text: "Session & Power"; color: Theme.text; font.pixelSize: 15; font.bold: true }

            PowerAction { label: "Lock"; color: Theme.surfaceAlt; onClicked: { OverlayState.closeAll(); VelaState.run("loginctl lock-session"); } }
            PowerAction { label: "Log Out"; color: Theme.surfaceAlt; onClicked: { OverlayState.closeAll(); VelaState.run("loginctl terminate-session ${XDG_SESSION_ID}"); } }
            PowerAction { label: "Reboot"; color: Theme.surfaceAlt; onClicked: { OverlayState.closeAll(); VelaState.run("systemctl reboot"); } }
            PowerAction { label: "Shut Down"; color: Theme.danger; onClicked: { OverlayState.closeAll(); VelaState.run("systemctl poweroff"); } }
        }
    }
}
