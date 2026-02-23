import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Hyprland
import qs

Scope {
    id: root

    property string edge: "right"

    property int panelThickness: 260
    property int startMargin: 0
    property int endMargin: 0
    
    property int activationDelay: 300 

    property bool isVertical: edge === "left" || edge === "right"
    property int itemWidth: isVertical ? (panelThickness - 30) : 150
    
    property int hiddenOffset: {
        if (edge === "right" || edge === "bottom") return panelThickness
        return -panelThickness
    }

    default property alias content: contentContainer.children

    PanelWindow {
        id: triggerWin
        
        anchors.top:    root.edge === "bottom" ? false : true
        anchors.bottom: root.edge === "top"    ? false : true
        anchors.left:   root.edge === "right"  ? false : true
        anchors.right:  root.edge === "left"   ? false : true

        margins.top:    root.isVertical ? root.startMargin : 0
        margins.bottom: root.isVertical ? root.endMargin : 0
        margins.left:   !root.isVertical ? root.startMargin : 0
        margins.right:  !root.isVertical ? root.endMargin : 0

        implicitWidth:  root.isVertical ? 4 : -1
        implicitHeight: !root.isVertical ? 4 : -1

        color: "transparent"
        exclusionMode: ExclusionMode.Ignore

        property int offsetMarginIdle: 3
        property int currentOffset: offsetMarginIdle

        MouseArea {
            id: triggerArea
            anchors.fill: parent
            hoverEnabled: true
            propagateComposedEvents: false
            
            anchors.leftMargin:   root.edge === "right"  ? triggerWin.currentOffset : 0
            anchors.rightMargin:  root.edge === "left"   ? triggerWin.currentOffset : 0
            anchors.topMargin:    root.edge === "bottom" ? triggerWin.currentOffset : 0
            anchors.bottomMargin: root.edge === "top"    ? triggerWin.currentOffset : 0

            Timer {
                id: openTimer
                interval: root.activationDelay
                repeat: false
                onTriggered: popup.openMenu()
            }

            onEntered: {
                if (root.activationDelay === 0 || popup.visible) {
                    popup.openMenu()
                } else {
                    openTimer.restart()
                }
            }

            onExited: {
                openTimer.stop()
                popup.closeMenu()
            }

            Rectangle {
                anchors.fill: parent
                color: Theme.backgroundPrimary
                
                opacity: openTimer.running ? 0.8 : 1.0

                anchors.leftMargin:   root.edge === "right"  ? -triggerWin.currentOffset : 0
                anchors.rightMargin:  root.edge === "left"   ? -triggerWin.currentOffset : 0
                anchors.topMargin:    root.edge === "bottom" ? -triggerWin.currentOffset : 0
                anchors.bottomMargin: root.edge === "top"    ? -triggerWin.currentOffset : 0

                topLeftRadius:      (root.edge === "right" || root.edge === "bottom") ? 10 : 0
                bottomLeftRadius:   (root.edge === "right" || root.edge === "top")    ? 10 : 0
                topRightRadius:     (root.edge === "left"  || root.edge === "bottom") ? 10 : 0
                bottomRightRadius:  (root.edge === "left"  || root.edge === "top")    ? 10 : 0
            }
        }
    }

    PopupWindow {
        id: popup
        anchor { window: triggerWin }
        
        implicitWidth:  root.isVertical ? root.panelThickness : triggerWin.width
        implicitHeight: !root.isVertical ? root.panelThickness : triggerWin.height
        
        visible: false 
        color: "transparent"

        property int slideValue: root.hiddenOffset

        function openMenu() {
            popup.visible = true
            closeTimer.stop()
            slideValue = 0
            triggerWin.currentOffset = 0
        }

        function closeMenu() {
            slideValue = root.hiddenOffset
            closeTimer.start() 
        }

        Timer {
            id: closeTimer
            interval: 300 
            onTriggered: {
                popup.visible = false
                triggerWin.currentOffset = triggerWin.offsetMarginIdle
            }
        }


        Rectangle {
            id: background
            color: Theme.borderPrimary
            anchors.fill: parent
            clip: true

            topLeftRadius:      (root.edge === "right" || root.edge === "bottom") ? Settings.radius : 0
            bottomLeftRadius:   (root.edge === "right" || root.edge === "top")    ? Settings.radius : 0
            topRightRadius:     (root.edge === "left"  || root.edge === "bottom") ? Settings.radius : 0
            bottomRightRadius:  (root.edge === "left"  || root.edge === "top")    ? Settings.radius : 0

            transform: Translate {
                x: root.isVertical ? popup.slideValue : 0
                y: !root.isVertical ? popup.slideValue : 0
                Behavior on x { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
                Behavior on y { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
            }

            Rectangle {
                color: Theme.backgroundPrimary
                anchors.fill: parent
                anchors.margins: 3

                topLeftRadius:      (root.edge === "right" || root.edge === "bottom") ? Settings.radius : 0
                bottomLeftRadius:   (root.edge === "right" || root.edge === "top")    ? Settings.radius : 0
                topRightRadius:     (root.edge === "left"  || root.edge === "bottom") ? Settings.radius : 0
                bottomRightRadius:  (root.edge === "left"  || root.edge === "top")    ? Settings.radius : 0 
            }

            MouseArea {
                id: backgroundMouse
                anchors.fill: parent
                hoverEnabled: true
                
                onEntered: {
                    openTimer.stop() 
                    popup.openMenu()
                }
                onExited: popup.closeMenu()

                Item {
                    id: contentContainer
                    anchors.fill: parent
                    anchors.margins: 15
                }
            }
        }
    }
}