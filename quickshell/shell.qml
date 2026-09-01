import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire as Pw
import Quickshell.Wayland as Wl

ShellRoot {
    Variants {
	model: Quickshell.screens
	delegate: Component {
	    PanelWindow { // The bar itself
		required property var modelData
		screen: modelData

		property int itemMargins: 8

		anchors.left: true
		anchors.right: true
		anchors.top: true
		color: "#00000000"
		implicitHeight: 25
		margins.left: itemMargins
		margins.right: itemMargins
		margins.top: itemMargins

		PanelWindow { id: session_menu // The menu that appears when clicking the "Session" button
		    anchors.left: true
		    anchors.top: true
		    color: "#00000000"
		    implicitHeight: 152
		    implicitWidth: 200
		    margins.top: itemMargins
		    margins.left: itemMargins
		    visible: false
		    Wl.BackgroundEffect.blurRegion: Region { item: session_menu_rectangle }

		    Rectangle { id: session_menu_rectangle // The rectangle with the borders and the dark background color
			anchors.fill: parent
			border.color: "#FFFFFFFF"
			border.width: 1
			color: "#D0303030"

			Rectangle { // Another rectangle that has margins
			    anchors.fill: parent
			    anchors.margins: 8
			    color: "#00000000"

			    ColumnLayout { // Container for each MenuButton (reusable Rectangle, see MenuButton.qml)
				spacing: 8

				MenuButton { textContent: "Power off"
				    MouseArea {
					anchors.fill: parent
					onClicked: poweroff.running = true
				    }

				    Process { id: poweroff
					command: [ "systemctl", "poweroff" ]
					onExited: running = false
				    }
				}
				
				MenuButton { textContent: "Reboot"
				    MouseArea {
					anchors.fill: parent
					onClicked: reboot.running = true
				    }

				    Process { id: reboot
					command: [ "systemctl", "reboot" ]
					onExited: running = false
				    }
				}
				
				MenuButton { textContent: "Sign out"
				    MouseArea {
					anchors.fill: parent
					onClicked: signout.running = true
				    }

				    Process { id: signout
					command: [ "uwsm", "stop" ]
					onExited: running = false
				    }
				}
			    }
			}
		    }
		}

		RowLayout { // The row inside the bar, that can contain different objects
		    anchors.fill: parent
		    spacing: itemMargins

		    BarElement { width: 80 // Session button
			MouseArea {
			    anchors.fill: parent
			    onClicked: session_menu.visible = !session_menu.visible
			}

			textContent: "Session"
		    }

		    Item {
			Layout.fillWidth: true
		    }

		    BarElement { width: 265 // Audio
			// Tracking the Pipewire object (sink or source) is required to get some information about it
			// See https://quickshell.org/docs/v0.3.0/types/Quickshell.Services.Pipewire/
			Pw.PwObjectTracker {
			    objects: [ Pw.Pipewire.defaultAudioSink, Pw.Pipewire.defaultAudioSource ]
			}

			textContent: {
			    let sink = Pw.Pipewire.defaultAudioSink
			    let source = Pw.Pipewire.defaultAudioSource

			    // Check if the sink/source is muted
			    let sinkPercentage = sink.audio.muted ? "MT" : Math.round(sink.audio.volume * 100)
			    let sourcePercentage = source.audio.muted ? "MT" : Math.round(source.audio.volume * 100)

			    // The string value to return to text. Note ` is used for concatenation
			    return `Microphone ${sourcePercentage}% | Speaker ${sinkPercentage}%`
			}
		    }

		    BarElement { width: 160 // Clock
			SystemClock {
			    id: clock
			    precision: SystemClock.Minutes
			}

			textContent: Qt.formatDateTime(clock.date, "ddd dd MMM hh:mm")
		    }
		}
	    }
	}
    }
}
