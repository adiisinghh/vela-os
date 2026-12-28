import Quickshell
import QtQuick

// One bar per connected screen. Reserves space at the top of the output.
Variants {
    model: Quickshell.screens

    PanelWindow {
        required property var modelData
        screen: modelData

        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: Theme.barHeight
        color: Theme.bg

        Rectangle {
            anchors.fill: parent
            color: Theme.bg

            Row {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: 12
                spacing: 10

                Rectangle {
                    width: 126
                    height: 28
                    radius: 8
                    color: OverlayState.launcherVisible ? Theme.accent : Theme.surface

                    Row {
                        anchors.centerIn: parent
                        spacing: 8
                        Text { text: "◆"; color: Theme.accent; font.pixelSize: 14 }
                        Text { text: "Vela OS"; color: Theme.text; font.pixelSize: Theme.fontSize; font.bold: true }
                    }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: OverlayState.toggleLauncher()
                    }
                }

                Rectangle {
                    width: 124
                    height: 24
                    radius: 6
                    color: Theme.surfaceAlt
                    Text {
                        anchors.centerIn: parent
                        text: VelaState.mode === "full" ? "FULL · KWin" : "LIGHT · " + VelaState.mode.toUpperCase()
                        color: Theme.muted
                        font.pixelSize: 11
                    }
                }

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: VelaState.hostname + "  ·  " + VelaState.kernel
                    color: Theme.muted
                    font.pixelSize: 12
                }
            }

            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 12
                spacing: 12

                Item {
                    width: 220
                    height: 30

                    Row {
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 12

                        Text { text: VelaState.network === "100" ? "◎" : "◌"; color: Theme.muted; font.pixelSize: 12 }
                        Text {
                            visible: VelaState.battery >= 0
                            text: (VelaState.charging ? "⚡" : "▮") + VelaState.battery + "%"
                            color: Theme.muted
                            font.pixelSize: 12
                        }
                        Text { text: VelaState.muted ? "🔇" : "🔊"; color: Theme.muted; font.pixelSize: 12 }
                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            Text { text: VelaState.time; color: Theme.text; font.pixelSize: 13; font.bold: true }
                            Text { text: VelaState.date; color: Theme.muted; font.pixelSize: 9 }
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: OverlayState.toggleQuick()
                    }
                }

                Rectangle {
                    width: 30
                    height: 28
                    radius: 8
                    color: OverlayState.powerVisible ? Theme.accent : Theme.surface
                    Text { anchors.centerIn: parent; text: "⏻"; color: Theme.text; font.pixelSize: 14 }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: OverlayState.togglePower()
                    }
                }
            }
        }
    }
}
