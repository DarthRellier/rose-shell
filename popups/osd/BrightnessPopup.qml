pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import qs
import qs.services
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

PanelWindow {
    // Settings

    id: root

    anchors.bottom: true
    implicitHeight: ThemeMetrics.osdPopupHeight + ThemeMetrics.osdPopupBottomPadding
    implicitWidth: ThemeMetrics.osdPopupWidth

    color: "transparent"
    aboveWindows: true
    exclusionMode: ExclusionMode.Ignore

    property bool active: true

    Component.onCompleted: {
        if (this.WlrLayershell != null) {
            this.WlrLayershell.layer = WlrLayer.Overlay;
        }
    }

    BackgroundEffect.blurRegion: Region {
        item: contentRect
        radius: contentRect.radius
    }

    WlrLayershell.namespace: "quickshell-popup"

    // Content
    Rectangle {
        id: contentRect

        implicitHeight: ThemeMetrics.osdPopupHeight
        implicitWidth: ThemeMetrics.osdPopupWidth
        radius: ThemeMetrics.osdPopupHeight / 2

        color: ThemeColors.getTransparent(ThemeColors.overlay, 0.8)

        border.width: ThemeMetrics.generalBorder
        border.color: ThemeColors.highlightMed

        y: ThemeMetrics.osdPopupBottomPadding + height

        RowLayout {
            anchors.fill: parent
            anchors.verticalCenter: parent.verticalCenter

            spacing: 5

            Text {
                text: getBrightnessSymbol(Brightness.brightnessPct)
                font.family: ThemeFonts.symbols
                font.pointSize: 12
                color: ThemeColors.text

                Layout.leftMargin: 10

                function getBrightnessSymbol(brightness) {
                    if (brightness < 25) {
                        return "󰃞";
                    } else if (brightness < 75) {
                        return "󰃟";
                    } else {
                        return "󰃠";
                    }
                }
            }

            ProgressBar {
                id: progressBar
                Layout.preferredHeight: ThemeMetrics.osdProgressBarHeight
                Layout.preferredWidth: ThemeMetrics.osdProgressBarWidth

                background: Rectangle {
                    anchors.fill: parent
                    color: "transparent"
                }

                contentItem: Item {
                    anchors.fill: parent
                    Rectangle {
                        anchors.fill: parent
                        color: ThemeColors.surface
                        radius: height / 2
                    }
                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }
                        width: progressBar.visualPosition * parent.width
                        radius: height / 2
                        color: ThemeColors.rose
                    }
                }

                from: 0.0
                to: 100.0

                value: Brightness.brightnessPct

                Behavior on value {
                    NumberAnimation {
                        duration: 100
                    }
                }
            }
        }

        // Animations
        Timer {
            id: visibleTimer
            interval: 1000
            running: false

            onTriggered: {
                contentRect.y = ThemeMetrics.osdPopupBottomPadding + root.height;
            }
        }

        Connections {
            target: Brightness

            function onBrightnessChanged() {
                contentRect.y = 0;
                visibleTimer.restart();
            }
        }

        Behavior on y {
            NumberAnimation {
                duration: 200
                easing.type: Easing.InOutCubic
            }
        }
    }
}
