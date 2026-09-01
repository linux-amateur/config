import QtQuick

Rectangle {
    property string textContent

    border.color: "white"
    border.width: 1
    color: "#D0303030"
    implicitHeight: 25
    radius: 20

    Text {
	anchors.horizontalCenter: parent.horizontalCenter
	anchors.verticalCenter: parent.verticalCenter
	color: "white"
	font.family: "JetBrainsMono Nerd Font"
	font.pixelSize: 14
	text: textContent
    }
}
