import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

import "."

    ShellRoot {
        id: root

        property int marginsValue: 5
        property int itemSpacing: 15
        property int innerPadding: 15

        PanelShell {
        id: rightPanel 
        edge: "right"
        panelThickness: 350
        startMargin: 300
        endMargin: 5

        ColumnLayout {
            anchors.fill: parent
            spacing: 10 

            FileLauncher {
                Layout.fillWidth: true 
                
                Layout.fillHeight: true 

                folderPath: "/favorites"
                nameFilter: ".sh"
                title: "Favorites"
            }

            MiniPlayer {
                Layout.fillWidth: true
                Layout.preferredHeight: 120
            }

            MenuWidget {
                Layout.fillWidth: true
                Layout.preferredHeight: 300
            }
        }
    }
}
