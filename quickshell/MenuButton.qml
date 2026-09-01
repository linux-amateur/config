import QtQuick

Rectangle {
    property string textContent

    border.color: "white"
    border.width: 1
    color: "#00000000"
    implicitHeight: 40
    implicitWidth: 184

    Text {
	anchors.left: parent.left
	anchors.leftMargin: 8
	anchors.verticalCenter: parent.verticalCenter
	color: "white"
	font.family: "JetBrainsMono Nerd Font"
	font.pixelSize: 14
	text: textContent
    }
}
