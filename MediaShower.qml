import QtQuick
import QtMultimedia
import Qt5Compat.GraphicalEffects

Item {
    id: root

    property string mediaSource: ""

    property int fillMode: VideoOutput.PreserveAspectCrop

    property real opacityValue: 1.0

    property real volume: 0.0

    width: 400
    height: 300

    readonly property bool isImage: {
        if (!mediaSource) return false
        var ext = mediaSource.toLowerCase().split('.').pop()
        var imageExts = ["jpg", "jpeg", "png", "gif", "bmp", "svg", "webp"]
        return imageExts.includes(ext)
    }

    // Видео элемент (виден только если не изображение)
    Video {
        id: videoPlayer
        anchors.fill: parent
        source: !root.isImage ? mediaSource : ""
        fillMode: root.fillMode
        opacity: opacityValue
        volume: root.volume
        muted: volume === 0.0
        loops: -1
        visible: !root.isImage && source !== ""

        focus: true
        Keys.enabled: false
        playbackRate: 1.0

        Component.onCompleted: {
            if (!root.isImage && source !== "") {
                play()
            }
        }

        onErrorOccurred: {
            imageLoader.source = mediaSource
            imageLoader.visible = true
            visible = false
        }
    }

// Если используете QtGraphicalEffects, раскомментируйте DropShadow ниже

Image {
    id: imageLoader
    anchors.fill: parent
    source: root.isImage ? mediaSource : ""
    fillMode: Image.PreserveAspectCrop
    opacity: opacityValue
    visible: root.isImage && source !== ""
    mipmap: true

    // Логика определения текста ошибки
    property string errorMessage: ""

    onStatusChanged: {
        if (source.toString().endsWith("/")) {
            errorMessage = "Нет изображения"; // "No image"
        } else if (status === Image.Error) {
            errorMessage = "Ошибка загрузки"; // "Load error"
        } else {
            errorMessage = "";
        }
    }

    // КОНТЕЙНЕР ОШИБКИ
    Item {
        anchors.fill: parent
        visible: imageLoader.errorMessage !== ""

        // Карточка ошибки
        Rectangle {
            id: errorCard
            width: Math.min(parent.width - 20, 180)
            height: contentCol.height + 32
            anchors.centerIn: parent
            radius: 12

            color: Theme.backgroundSecondary
            border.color: Theme.backgroundTertiary
            border.width: 1

            // Тень (Native QML имитация)
            Rectangle {
                z: -1
                anchors.fill: parent
                anchors.topMargin: 3
                anchors.bottomMargin: -3
                radius: 12
                color: Theme.shadowColor
            }

            Column {
                id: contentCol
                anchors.centerIn: parent
                width: parent.width - 24
                spacing: 8

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: imageLoader.status === Image.Error ? "" : "🖼"
                    font.pixelSize: 32
                    color: Theme.error
                    font.bold: true
                }

                Text {
                    id: errorTextDisplay
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: imageLoader.errorMessage
                    color: Theme.textPrimary
                    font.pixelSize: 13
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                // Маленькая подсказка (опционально)
                Text {
                    visible: imageLoader.status === Image.Error
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Check file name in Theme.qml"
                    color: Theme.textSecondary
                    font.pixelSize: 10
                    horizontalAlignment: Text.AlignHCenter
                }
            }
        }
    }
}

    onMediaSourceChanged: {
        if (mediaSource !== "") {
            Qt.callLater(function() {
                if (!isImage) {
                    videoPlayer.seek(0)
                    videoPlayer.play()
                    videoPlayer.visible = true
                    imageLoader.visible = false
                } else {
                    imageLoader.visible = true
                    videoPlayer.visible = false
                }
            })
        } else {
            videoPlayer.visible = false
            imageLoader.visible = false
        }
    }
}