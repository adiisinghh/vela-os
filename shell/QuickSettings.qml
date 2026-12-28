import Quickshell
import QtQuick

FloatingWindow {
    visible: OverlayState.quickVisible
    width: 330
    height: 360
    color: Theme.surface
    title: "Vela Quick Settings"

    Rectangle {
        anchors.fill: parent
        color: Theme.surface
        radius: Theme.radius

        Column {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 14

            Text { text: "Quick Settings"; color: Theme.text; font.pixelSize: 16; font.bold: true }

            Row { spacing: 10
                ToggleChip { label: "Wi-Fi"; active: VelaState.wifi; onClicked: VelaState.toggleWifi() }
                ToggleChip { label: "Bluetooth"; active: VelaState.bluetooth; onClicked: VelaState.toggleBluetooth() }
            }

            Column {
                width: parent.width
                spacing: 4
                Text { text: "Volume · " + VelaState.volume + "%"; color: Theme.text; font.pixelSize: 12 }
                Rectangle {
                    width: parent.width
                    height: 8
                    radius: 4
                    color: Theme.surfaceAlt
                    Rectangle { width: parent.width * VelaState.volume / 100; height: parent.height; radius: 4; color: Theme.accent }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: VelaState.setVolume(Math.round(mouseX / parent.width * 100))
                    }
                }
                Text {
                    text: "Mute / Unmute"
                    color: Theme.muted
                    font.pixelSize: 11
                    MouseArea { anchors.fill: parent; onClicked: VelaState.toggleMute() }
                }
            }

            Column {
                visible: VelaState.brightness >= 0
                width: parent.width
                spacing: 4
                Text { text: "Brightness · " + VelaState.brightness + "%"; color: Theme.text; font.pixelSize: 12 }
                Rectangle {
                    width: parent.width
                    height: 8
                    radius: 4
                    color: Theme.surfaceAlt
                    Rectangle { width: parent.width * VelaState.brightness / 100; height: parent.height; radius: 4; color: Theme.accentAlt }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: VelaState.setBrightness(Math.max(1, Math.round(mouseX / parent.width * 100)))
                    }
                }
            }

            Rectangle {
                width: parent.width
                height: 40
                radius: 8
                color: Theme.surfaceAlt
                Text { anchors.centerIn: parent; text: "Session: " + VelaState.mode + "  (" + VelaState.network + ")"; color: Theme.text; font.pixelSize: 12 }
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: { OverlayState.closeAll(); VelaState.launch("konsole -e vela-doctor"); }
                }
            }
        }
    }
}
