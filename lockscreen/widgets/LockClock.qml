import QtQuick
import qs
import qs.services

Text {
    text: Qt.formatDateTime(Time.clock.date, "h:mm AP")

    font.pointSize: 48
    font.family: ThemeFonts.font

    color: ThemeColors.getWallpaperContrastColor()
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
}
