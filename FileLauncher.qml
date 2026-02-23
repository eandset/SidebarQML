import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Hyprland
import Qt.labs.folderlistmodel
import Qt.labs.platform as Platform
import "."

Item {
    id: shell

    property string title: "Favorites"
    property string folderPath: "/favorites"
    property string nameFilter: ".txt"

    property string homeUrl: Settings.homeUrl
    property string targetUrl: homeUrl + shell.folderPath

    Rectangle {
        id: background
        color: "transparent"
        anchors.fill: parent
        clip: true

        MouseArea {
            id: backgroundMouse
            anchors.fill: parent
            
            Item {
                id: headerArea
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right

                Text {
                    width: 65
                    height: 18
                    text: shell.title
                    color: Theme.textSecondary
                    font.bold: true
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignTop
                    anchors.centerIn: parent
                    anchors.verticalCenterOffset: 10
                }
                Rectangle {
                    anchors.top: parent.top
                    anchors.left: parent.left
                    anchors.right: parent.right

                    anchors.margins: 10
                    anchors.topMargin: 25
                    height: 1
                    color: Theme.separator
                }
            }

            ListView {
                id: appList
                anchors.fill: parent
                
                anchors.margins: 10
                anchors.topMargin: 30
                
                orientation: ListView.Vertical
                
                spacing: 5
                clip: true

                model: FolderListModel {
                    folder: shell.targetUrl
                    nameFilters: [ "*" + shell.nameFilter ]
                    showDirs: false
                }

                delegate: FunctionButton {
                    width: appList.width
                    height: 40
                    
                    text: fileName.replace(shell.nameFilter, "")
                    action: {
                        var path = fileUrl.toString().replace("file://", "")
                        return "zsh " + path
                    }
                    
                    // Переопределяем цвета для этого списка
                    colorNormal: "transparent"
                    colorSelected: Theme.selection
                }
            }
        }
    }
}