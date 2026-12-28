import Quickshell
import QtQuick

// Application / command launcher (Super/brand button in the top bar).
FloatingWindow {
    visible: OverlayState.launcherVisible
    width: 520
    height: 420
    color: Theme.bg
    title: "Vela Launcher"

    readonly property var apps: [
        { name: "Terminal", hint: "konsole", cmd: "konsole" },
        { name: "Files", hint: "dolphin", cmd: "dolphin" },
        { name: "Location Bar", hint: "wofi (light)", cmd: "wofi --show drun" },
        { name: "Compatibility Center", hint: "wine / proton / waydroid", cmd: "konsole -e vela-compat status" },
        { name: "System Doctor", hint: "vela-doctor", cmd: "konsole -e vela-doctor" },
        { name: "Lock Screen", hint: "loginctl", cmd: "loginctl lock-session" }
    ]

    property string query: ""
    readonly property var matches: apps.filter(function(a) {
        return a.name.toLowerCase().indexOf(query.toLowerCase()) >= 0
            || a.hint.toLowerCase().indexOf(query.toLowerCase()) >= 0;
    })

    Rectangle {
        anchors.fill: parent
        color: Theme.bg
        radius: Theme.radius

        Column {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            Rectangle {
                width: parent.width
                height: 44
                radius: 8
                color: Theme.surface

                TextInput {
                    id: search
                    anchors.fill: parent
                    anchors.margins: 12
                    color: Theme.text
                    font.pixelSize: 16
                    placeholderText: "Search apps and commands…"
                    onTextChanged: query = text
                    onAccepted: {
                        if (matches.length > 0) {
                            VelaState.launch(matches[0].cmd);
                            OverlayState.closeAll();
                        }
                    }
                }
            }

            ListView {
                width: parent.width
                height: parent.height - 68
                clip: true
                model: matches
                delegate: Rectangle {
                    width:ListView.view.width
                    height: 48
                    radius: 8
                    color: mouse.containsMouse ? Theme.surfaceAlt : "transparent"

                    Row {
                        anchors.left: parent.left
                        anchors.leftMargin: 12
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 14
                        Text { text: "◆"; color: Theme.accent; font.pixelSize: 12 }
                        Text { text: modelData.name; color: Theme.text; font.pixelSize: 14; font.bold: true }
                        Text { text: modelData.hint; color: Theme.muted; font.pixelSize: 11 }
                    }

                    MouseArea {
                        id: mouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            VelaState.launch(modelData.cmd);
                            OverlayState.closeAll();
                        }
                    }
                }
            }
        }
    }

    onVisibleChanged: {
        if (visible) {
            query = "";
            search.text = "";
            search.forceActiveFocus();
        }
    }
}
