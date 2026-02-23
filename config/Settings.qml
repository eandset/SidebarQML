pragma Singleton
import QtQuick
import Qt.labs.folderlistmodel
import Qt.labs.platform as Platform

QtObject {
    readonly property int radius: 8
    readonly property int margin: 5
    readonly property int spacing: 15
    readonly property int padding: 15

    readonly property string homeUrl: Platform.StandardPaths.standardLocations(Platform.StandardPaths.HomeLocation)[0] + "/"

    readonly property string quickshellPath: homeUrl + ".config/quickshell/"
    readonly property string assetsPath: quickshellPath + "assets/"
    readonly property string videosPath: assetsPath + "video/"
    readonly property string imagesPath: assetsPath + "images/"
}