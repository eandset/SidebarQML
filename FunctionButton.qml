import QtQuick
import Quickshell
import Quickshell.Hyprland
import Qt5Compat.GraphicalEffects

import "."

Rectangle {
    id: root

    property string name: ""
    property string text: ""
    property string icon: ""
    property string textIcon: ""
    property string action: ""

    property var tooltip: null

    property color colorNormal: Theme.accentSecondary
    property color colorSelected: Theme.selection

    width: 50
    height: 50
    radius: Settings.radius
    color: btnMouse.containsMouse ? colorSelected : colorNormal 

    Behavior on color {
        ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
    }

    scale: btnMouse.containsMouse ? 0.95 : 1.0
    Behavior on scale {
        NumberAnimation { duration: 150; easing.type: Easing.OutBack }
    }

    layer.enabled: true
    layer.effect: DropShadow {
        transparentBorder: true
        horizontalOffset: 0
        verticalOffset: btnMouse.containsMouse ? 4 : 2
        radius: btnMouse.containsMouse ? 8 : 4
        samples: 17
        color: "#40000000"
        
        Behavior on verticalOffset {
            NumberAnimation { duration: 150 }
        }
        Behavior on radius {
            NumberAnimation { duration: 150 }
        }
    }

    Image {
        id: iconImg
        anchors.centerIn: parent
        width: 40; height: 40
        fillMode: Image.PreserveAspectFit
        visible: icon !== "" && !(iconImg.status === Image.Error)
        
        source: root.icon ? Settings.assets + root.icon : "" 

        Behavior on opacity {
            NumberAnimation { duration: 150 }
        }
    }

    // Текст кнопки (приоритет: text -> textIcon -> "?")
    Text {
        id: buttonText
        anchors.centerIn: parent
        visible: !iconImg.visible || root.text !== ""
        text: {
            if (root.text !== "") return root.text
            if (root.textIcon !== "") return root.textIcon
            return "?"
        }
        color: Theme.textPrimary
        font.bold: true
        font.pixelSize: {
            if (root.text !== "") return 14
            if (root.textIcon !== "") return 18
            return 18
        }

        scale: btnMouse.containsMouse ? 1.2 : 1.0
        Behavior on scale {
            NumberAnimation { duration: 150; easing.type: Easing.OutBack }
        }
    }

    MouseArea {
        id: btnMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        
        onEntered: {
            if (root.tooltip !== null)
                root.tooltip.text = root.name
        }
        onExited: {
            if (root.tooltip !== null)
                root.tooltip.text = ""
        }

        onClicked: {
            clickAnim.restart();
            
            if (root.action !== "") {
                Quickshell.execDetached(["sh", "-c", root.action])
            } else {
                console.warn("SystemButton: Action is empty for " + root.name)
            }
        }
    }

    SequentialAnimation {
        id: clickAnim
        PropertyAction { target: root; property: "scale"; value: 0.85 }
        PauseAnimation { duration: 150 }
        PropertyAction { target: root; property: "scale"; value: 1.0 }
    }
}