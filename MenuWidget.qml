import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Quickshell
import Quickshell.Hyprland
import QtMultimedia

// import "../.."

Rectangle {
    id: root
    
    color: Theme.backgroundSecondary
    radius: Settings.radius
    clip: true

    Column {
        id: mainLayout
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Item {
            id: middleSection
            width: parent.width
            height: 130

            Row {
                anchors.fill: parent
                spacing: 8

                Item {
                    width: parent.width - rightColumn.width - 10 
                    height: parent.height

                    Rectangle {
                        id: videoMask
                        anchors.fill: parent
                        radius: Settings.radius
                        visible: false
                    }

                    MediaShower {
                        id: video
                        anchors.fill: parent
                        mediaSource: Settings.assetsPath + Theme.mediaName

                        fillMode: VideoOutput.PreserveAspectCrop
                        
                        layer.enabled: true
                        layer.effect: OpacityMask {
                            maskSource: videoMask
                        }
                    }
                }

                Column {
                    id: rightColumn
                    width: 100
                    height: parent.height
                    spacing: 8

                    Item {
                        width: parent.width
                        height: parent.height - btnPet.height - rightColumn.spacing
                        
                        // Тень (Native QML имитация)
                        Rectangle {
                            z: -1
                            anchors.fill: parent
                            anchors.topMargin: 3
                            anchors.bottomMargin: -3
                            radius: 8
                            color: Theme.shadowColor
                        }

                        Cava {
                            anchors.fill: parent

                            barWidth: 7
                            
                            colorBar: Theme.accentPrimaryHover
                            colorBackground: Theme.backgroundSecondary
                            radiusBackground: 8

                            paddingX: 8
                            paddingY: 5
                        }
                    }

                    Rectangle {
                        id: btnPet
                        color: petMouse.containsMouse ? Theme.accentPrimary : Theme.accentInvert
                        radius: Settings.radius
                        width: parent.width
                        height: 40

                        border.color: Theme.accentPrimary

                        Behavior on color {
                            ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
                        }

                        Behavior on radius {
                            NumberAnimation { duration: 150; easing.type: Easing.OutBack }
                        }

                        // Анимация масштаба при наведении
                        scale: petMouse.containsMouse ? 1.02 : 1.0
                        Behavior on scale {
                            NumberAnimation { duration: 150; easing.type: Easing.OutBack }
                        }

                        property real borderWidthAnim: 2
                        border.width: borderWidthAnim
                        Behavior on border.width {
                            NumberAnimation { duration: 100; easing.type: Easing.OutCubic }
                        }

                        Text {
                            text: "Почухать"
                            color: petMouse.containsMouse
                                ? Theme.textOnAccent
                                : Theme.textPrimary
                            anchors.centerIn: parent
                            font.bold: true
                            font.pixelSize: 13

                            Behavior on color {
                                ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
                            }

                            // Анимация масштаба текста
                            scale: petMouse.containsMouse ? 1.05 : 1.0
                            Behavior on scale {
                                NumberAnimation { duration: 150; easing.type: Easing.OutBack }
                            }
                        }

                        MouseArea {
                            id: petMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            
                            onContainsMouseChanged: {
                                if (containsMouse) {
                                    cursorShape = Qt.PointingHandCursor;
                                } else {
                                    cursorShape = Qt.ArrowCursor;
                                }
                            }
                            
                            onClicked: {
                                btnPet.scale = 0.98;
                                clickAnim.restart();
                            }
                        }

                        SequentialAnimation {
                            id: clickAnim
                            PropertyAction { target: btnPet; property: "scale"; value: 0.98 }
                            PauseAnimation { duration: 50 }
                            PropertyAction { target: btnPet; property: "scale"; value: 1.02 }
                        }

                        SequentialAnimation on borderWidthAnim {
                            loops: Animation.Infinite
                            running: petMouse.containsMouse
                            
                            NumberAnimation { to: 3; duration: 800; easing.type: Easing.InOutSine }
                            NumberAnimation { to: 2; duration: 800; easing.type: Easing.InOutSine }
                        }
                    }
                }
            }
        }

        Rectangle { width: parent.width; height: 1; color: Theme.separator; opacity: 0.5 }

        ButtonSection {
            id: buttonSection

            listModel: ListModel {
                ListElement { name: "WiFi"; textIcon: ""; action: "nm-connection-editor" }
                ListElement { name: "Sound"; textIcon: ""; action: "pavucontrol"; }
                ListElement { name: "Settings"; textIcon: ""; action: "~/.config/hypr/scripts/Kool_Quick_Settings.sh" }
                ListElement { name: "Picker"; textIcon: ""; action: "sleep 0.7 && hyprpicker | wl-copy" }
                ListElement { name: "Btop"; textIcon: "󰍹"; action: "~/.config/hypr/scripts/WaybarScripts.sh --btop" }
                ListElement { name: "Cava pink"; textIcon: "󰲹"; action: "kitty cava -p ~/.config/cava/config-pink" }
            }
        }
        
        Item {
            width: parent.width - 10
            height: 70

            Row {
                layoutDirection: Qt.RightToLeft 
                anchors.fill: parent
                spacing: 10

                Item {
                    width: 40
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                FunctionButton {
                    name: "Power"
                    textIcon: "⏻"
                    action: "~/.config/hypr/scripts/Wlogout.sh"

                    colorNormal: Theme.buttonPower

                    radius: 12
                    width: 45
                    height: 45
                    anchors.bottom: parent.bottom
                }
                }

                Item {
                    width: 40
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                FunctionButton {
                    name: "Settings QS"
                    textIcon: ""
                    action: "code ~/.config/quickshell"

                    tooltip: buttonSection.children[1]

                    colorNormal: Theme.accentTertiary

                    width: 40
                    height: 40
                    anchors.bottom: parent.bottom
                }
                }

                Item {
                    width: 40
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                FunctionButton {
                    name: "Style QS"
                    textIcon: ""
                    action: `code ~/.config/quickshell/Theme.qml`

                    tooltip: buttonSection.children[1]

                    colorNormal: Theme.accentTertiary

                    width: 40
                    height: 40
                    anchors.bottom: parent.bottom
                }
                }
            }
        }
    }
}