import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs

Item {
    id: root

    property string colorBackground: "transparent"
    property string colorBar: "white"
    property int radiusBackground: 1
    property int radiusBar: 1

    property int barsCount: 10
    property int barHeight: 20
    property int barWidth: 8
    property int spacing: 1

    property int paddingX: 5
    property int paddingY: 2

    readonly property int _calcWidth: (barWidth * barsCount) + (spacing * (barsCount - 1)) + (paddingX * 2)
    readonly property int _calcHeight: barHeight + (paddingY * 2)

    implicitWidth: _calcWidth
    implicitHeight: _calcHeight
    width: _calcWidth
    height: _calcHeight

    Rectangle {
        id: bg
        anchors.fill: parent
        color: root.colorBackground
        radius: root.radiusBackground

        border.color: Theme.backgroundTertiary
        border.width: 1

        clip: true

        property var output: []

        Process {
            id: proc
            running: true

            command: ["cava", "-p", "/home/eand/.config/cava/conf.txt"] 
            
            stdout: SplitParser {
                onRead: (data) => {
                    bg.output = data.split(";")
                }
            }
        }

        Row {
            id: layout

            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.margins: root.paddingY
            anchors.leftMargin: root.paddingX
            
            spacing: root.spacing

            Repeater {
                model: root.barsCount

                Item {
                    width: root.barWidth
                    height: root.barHeight

                    Rectangle {
                        width: parent.width
                        anchors.bottom: parent.bottom

                        color: root.colorBar
                        radius: root.radiusBar

                        height: {
                            if (bg.output[index] < 2)
                                return 2

                            if (!bg.output || index >= bg.output.length)
                                return 2
                            
                            var val = parseFloat(bg.output[index])
                            
                            return isNaN(val) ? 2 : val
                        }

                        Behavior on height { NumberAnimation { duration: 50 } }
                    }
                }
            }
        }
    }
}
