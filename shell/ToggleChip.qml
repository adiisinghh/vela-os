import QtQuick

Rectangle {
    id: chip
    property string label: ""
    property bool active: false
    signal clicked()

    width: 136
    height: 36
    radius: 8
    color: chip.active ? Theme.accent : Theme.surfaceAlt

    Text {
        anchors.centerIn: parent
        text: (chip.active ? "● " : "○ ") + chip.label
        color: chip.active ? Theme.bg : Theme.text
        font.pixelSize: 12
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: chip.clicked()
    }
}
