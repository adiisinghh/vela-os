import QtQuick

Rectangle {
    id: action
    property string label: ""
    property color color: "#262e3e"
    signal clicked()

    width: parent.width
    height: 40
    radius: 8
    color: action.color

    Text {
        anchors.centerIn: parent
        text: action.label
        color: Theme.text
        font.pixelSize: 13
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: action.clicked()
    }
}
