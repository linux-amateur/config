import QtQuick
import Quickshell

ShellRoot {
    Variants {
	model: Quickshell.screens

	delegate: Component {
	    PanelWindow {
		required property ShellScreen modelData
		screen: modelData

		anchors {
		    left: true
		    right: true
		    top: true
		}

		color: "transparent"
		implicitHeight: 25

		margins {
		    left: 10
		    right: 10
		    top: 10
		}

		Rectangle {
		    anchors {
			fill: parent
		    }

		    color: "#A0222436"
		    radius: 15

		    Text {
			SystemClock {
			    id: clock
			}

			anchors {
			    right: parent.right
			    rightMargin: 15
			    verticalCenter: parent.verticalCenter
			}

			color: "#FFFFFF"

			font {
			    bold: true
			    family: "JetBrainsMono Nerd Font"
			    pixelSize: 16
			}

			text: Qt.formatDateTime(clock.date, "ddd dd MMM hh:mm")
		    }
		}
	    }
	}
    }
}
