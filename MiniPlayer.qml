import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Qt5Compat.GraphicalEffects

import "."

Rectangle {
    id: root
    
    width: 200
    height: 80
    
    color: Theme.backgroundSecondary
    radius: Settings.radius

    property string trackTitle: "No Media"
    property string trackArtist: "Stopped"
    property string trackUrl: ""
    property bool isPlaying: false

    Process {
        id: monitor
        running: true

        command: ["playerctl", "metadata", "--format", "{{status}}|#|{{artist}}|#|{{title}}|#|{{mpris:artUrl}}", "-F"]
        
        stdout: SplitParser {
            onRead: (data) => {
                var parts = data.trim().split("|#|")
                
                // playerctl может вернуть меньше полей, если чего-то нет, проверяем длину
                if (parts.length >= 1) {
                    root.isPlaying = (parts[0] === "Playing")

                    root.trackArtist = (parts.length > 1 && parts[1] !== "") ? parts[1] : "Unknown Artist"
                    
                    root.trackTitle = (parts.length > 2 && parts[2] !== "") ? parts[2] : "Unknown Title"
                    
                    if (parts.length > 3 && parts[3] !== "") {
                        root.trackUrl = parts[3]
                    } else {
                        root.trackUrl = ""
                    }
                }
            }
        }
        onExited: restartTimer.start()
    }

    Timer {
        id: restartTimer
        interval: 2000
        onTriggered: if (!monitor.running) monitor.running = true
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Rectangle {
            id: faceImage

            width: 120
            Layout.fillHeight: true
            color: Theme.backgroundTertiary
            radius: Settings.radius
            clip: true

            Rectangle {
                id: imageMask
                anchors.fill: parent
                radius: Settings.radius
                visible: false
            }

            Image {
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
                source: root.trackUrl
                
                visible: status === Image.Ready && source != ""

                layer.enabled: true
                layer.effect: OpacityMask {
                    maskSource: imageMask
                }

                Rectangle {
                    anchors.fill: parent
                    color: Theme.backgroundTertiary
                    visible: !parent.visible
                    opacity: 0.5
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 10

            Text {
                id: title

                text: root.trackTitle
                color: Theme.textPrimary
                font.bold: true
                font.pixelSize: 13
                elide: Text.ElideRight
                Layout.fillWidth: true
            }

            Text {
                id: creator

                text: root.trackArtist
                color: Theme.textSecondary
                font.pixelSize: 11
                elide: Text.ElideRight
                Layout.fillWidth: true
            }

            Row {
                Layout.topMargin: 5
                spacing: 15
                
                PlayerBtn {
                    Text {
                        anchors.centerIn: parent
                        text: "󰒮"
                        color: Theme.textPrimary
                        font.bold: true
                    }

                    onClicked: Quickshell.execDetached(["playerctl", "previous"])
                }

                PlayerBtn {
                    Rectangle {
                        anchors.fill: parent
                        color: Theme.accentPrimary
                        radius: width / 2

                        anchors.margins: -5
                    }

                    Text {
                        anchors.centerIn: parent
                        text: root.isPlaying ? "󰏤" : " "
                        color: Theme.textOnAccent
                        font.bold: true
                    }

                    onClicked: Quickshell.execDetached(["playerctl", "play-pause"])
                }

                PlayerBtn {
                    Text {
                        anchors.centerIn: parent
                        text: "󰒭"
                        color: Theme.textPrimary
                        font.bold: true
                    }
                    onClicked: Quickshell.execDetached(["playerctl", "next"])
                }
            }
        }
    }

    component PlayerBtn: Rectangle {
        property string icon: ""
        property bool isMain: false
        signal clicked()

        width: isMain ? 28 : 24
        height: width
        radius: width / 2
        color: mouse.containsMouse ? Theme.accentTertiary : (isMain ? Theme.accentInvert : "transparent")
        
        Image {
            anchors.centerIn: parent
            width: parent.width * 0.6
            height: parent.height * 0.6
        }

        MouseArea {
            id: mouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: parent.clicked()
        }
    }
}