import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Hyprland
import "."

Scope {
    id: root

    // --- ПУБЛИЧНЫЕ СВОЙСТВА ---
    property string edge: "right"
    property int panelThickness: 260
    property int startMargin: 0
    property int endMargin: 0
    
    // НОВОЕ: Задержка перед открытием в миллисекундах
    // 0 = мгновенно, 300-500 = комфортная задержка от случайных касаний
    property int activationDelay: 300 

    // ИЗМЕНЕНО: Теперь используем Item вместо Grid
    default property alias content: contentContainer.children
    property int itemWidth: isVertical ? (panelThickness - 30) : 150

    // --- ВНУТРЕННЯЯ ЛОГИКА ---
    property bool isVertical: edge === "left" || edge === "right"
    
    property int hiddenOffset: {
        if (edge === "right" || edge === "bottom") return panelThickness
        return -panelThickness
    }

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

            // НОВОЕ: Таймер задержки открытия
            Timer {
                id: openTimer
                interval: root.activationDelay
                repeat: false
                onTriggered: popup.openMenu()
            }

            // ИЗМЕНЕНО: Логика входа
            onEntered: {
                // Если задержка 0 или панель уже открыта (мышь вернулась с панели на триггер)
                if (root.activationDelay === 0 || popup.visible) {
                    popup.openMenu()
                } else {
                    // Иначе запускаем таймер ожидания
                    openTimer.restart()
                }
            }

            // ИЗМЕНЕНО: Логика выхода
            onExited: {
                // Если мы ушли с триггера, сразу глушим таймер открытия
                openTimer.stop()
                popup.closeMenu()
            }

            Rectangle {
                anchors.fill: parent
                color: Theme.backgroundPrimary
                
                // Визуальная подсказка: если таймер идет, можно чуть подсветить триггер
                // (опционально, сейчас просто меняем прозрачность или цвет)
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
            // Если таймер открытия еще тикает (мы случайно задели и сразу убрали),
            // то меню даже не начнет закрываться, оно просто не откроется.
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
                    
                    // Теперь дочерние элементы могут использовать anchors и свободное позиционирование
                }
            }
        }
    }
}