import QtQuick
import Quickshell
import Quickshell.Hyprland

import "."

Item {
    id: root
    width: parent.width
    height: 50

    property ListModel listModel: []

    ListView {
        id: list
        anchors.fill: parent
        orientation: ListView.Horizontal
        spacing: 10
        clip: true

        model: listModel

        delegate: FunctionButton {
            tooltip: tooltipText

            name: model.name
            icon: model?.icon ?? ""
            action: model.action
            textIcon: model.textIcon
        }
    }

    Text {
        id: tooltipText

        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter

        color: Theme.textSecondary
        font.pixelSize: 10
        font.italic: true

        height: 5
        
        // Плавное появление/исчезновение
        opacity: text !== "" ? 1.0 : 0.0
        Behavior on opacity {
            NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
        }
        
        property real targetBottomMargin: text !== "" ? -10 : -30
        anchors.bottomMargin: targetBottomMargin
        Behavior on anchors.bottomMargin {
            NumberAnimation { duration: 200; easing.type: Easing.OutBack }
        }
        
        scale: text !== "" ? 1.0 : 0.8
        Behavior on scale {
            NumberAnimation { duration: 200; easing.type: Easing.OutBack }
        }
    }
}
