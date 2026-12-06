pragma ComponentBehavior: Bound

import qs
import QtQuick
import QtQuick.Controls

Button {
    id: button

    property color pressedBg: ThemeColors.getTransparent(ThemeColors.highlightMed, 0.5)
    property color normalBg: ThemeColors.getTransparent(ThemeColors.overlay, 0.5)
    property color pressedFg: ThemeColors.text
    property color normalFg: ThemeColors.text

    property real pointSize: 12
    property real backgroundRadius: width / 2
    property real heightPadding: ThemeMetrics.generalPadding
    property real widthPadding: 0

    property bool useSymbolFont: false

    topPadding: heightPadding / 2
    bottomPadding: heightPadding / 2
    leftPadding: widthPadding / 2
    rightPadding: widthPadding / 2

    contentItem: Text {
        id: contentText
        horizontalAlignment: Text.AlignHCenter
        
        text: button.text
        color: button.pressed ? button.pressedFg : button.normalFg

        font.family: button.useSymbolFont ? ThemeFonts.symbols : ThemeFonts.font
        font.pointSize: button.pointSize

        elide: Text.ElideRight
        wrapMode: Text.WordWrap
    }

    background: Rectangle {
        id: backgroundRect

        implicitHeight: parent.childrenRect.height + button.heightPadding
        implicitWidth: parent.childrenRect.width + button.widthPadding

        radius: button.backgroundRadius

        color: button.pressed ? button.pressedBg : button.normalBg
    }
}
