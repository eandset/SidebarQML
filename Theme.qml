pragma Singleton
import QtQuick
import Qt.labs.folderlistmodel
import Qt.labs.platform as Platform

QtObject {
    // Font
    readonly property string fontMain: "JetBrainsMono Nerd Font Propo"
    readonly property int fontSizeSmall: 11
    readonly property int fontSizeNormal: 12
    readonly property int fontSizeItem: 16

    // Seporatos
    readonly property color separator: "#45475a"

    // Основные фоновые цвета
    readonly property color backgroundPrimary: "#1a0f15"    // Темный розово-фиолетовый фон
    readonly property color backgroundSecondary: "#25181f"  // Более светлый фоновый слой
    readonly property color backgroundTertiary: "#32202a"   // Акцентные панели
    
    // Акцентные цвета (кнопки, выделение)
    readonly property color accentPrimary: "#ff85a2"        // Основной розовый акцент
    readonly property color accentPrimaryHover: "#ff9eb6"   // Розовый при наведении
    readonly property color accentSecondary: "#d68ba0"      // Второстепенный розовый
    readonly property color accentTertiary: '#976674'       // Третичный для иконок
    readonly property color accentInvert: '#22191e'         // Инвертированный для кнопок
    readonly property color buttonPower: '#c04a4a'

    // Текст
    readonly property color textPrimary: "#f8e8ee"          // Основной текст
    readonly property color textSecondary: "#d9bfcc"        // Второстепенный текст
    readonly property color textDisabled: "#8a6c78"         // Неактивный текст
    readonly property color textOnAccent: "#1a0f15"         // Текст на акцентных элементах
    
    // Границы и разделители
    readonly property color borderPrimary: "pink"             // Основные границы
    readonly property color borderSecondary: "#4a3642"      // Внутренние разделители
    readonly property color borderAccent: "#ff85a2"         // Акцентные границы
    
    // Состояния
    readonly property color success: "#a3d9b1"              // Успех (мягкий зеленый)
    readonly property color warning: "#ffd6a1"              // Предупреждение (персиковый)
    readonly property color error: '#e14848'                // Ошибка (нежно-красный)
    readonly property color info: "#9ac6ff"                 // Инфо (голубой)
    
    // Интерактивные состояния
    readonly property color selection: "#40ff85a2"          // Выделение (розовый с прозрачностью)
    readonly property color hoverOverlay: "#ffffff10"       // Налет при наведении
    readonly property color pressedOverlay: "#00000015"     // Налет при нажатии
    
    // Специальные элементы
    readonly property color shadowColor: "#60000000"        // Тень
    readonly property color glowColor: "#30ff85a2"          // Свечение
    readonly property color overlayDim: "#801a0f15"         // Затемняющий оверлей

    readonly property string mediaName: "sticker1.webm"
    // readonly property string mediaName: "Парное.jpg"
    // readonly property string mediaName: "nofile"
    // readonly property string mediaName: ""
}
