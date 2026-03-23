import Quickshell
import Quickshell.Wayland
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import qs
import qs.Common

ClippingRectangle {
    id: systemTray;

    property SmallButton systemTrayButton;
    property bool open: false;

    readonly property int smallButtonHeight: Config.fontSize * 1.5 - 1;

    signal toggle();

    anchors.verticalCenter: parent.verticalCenter;

    implicitWidth: 0;
    implicitHeight: this.smallButtonHeight;
    topLeftRadius: Config.widgetBorderRadius;
    bottomLeftRadius: Config.widgetBorderRadius;
    color: Config.colors.hoverSecondaryBackground;
    visible: false;

    Behavior on implicitWidth {
        NumberAnimation {
            duration: Config.animationDuration;
            easing.type: Config.animationEasingType;
        }
    }

    onToggle: {
        if (open) {
            systemTrayRow.opacity = 0;
            systemTrayRow.width = this.implicitWidth = 0;

            delayVisibilityChange.start();

            this.open = false;

            systemTrayButton.topLeftRadius = Config.widgetBorderRadius;
            systemTrayButton.bottomLeftRadius = Config.widgetBorderRadius;
        }
        else {
            systemTrayButton.topLeftRadius = 0;
            systemTrayButton.bottomLeftRadius = 0;

            this.visible = true;

            systemTrayRow.opacity = 1;
            systemTrayRow.width = this.implicitWidth = systemTrayRow.implicitWidth;

            this.open = true;
        }
    }

    Timer {
        id: delayVisibilityChange;

        interval: Config.animationDuration;
        onTriggered: {
            if (!systemTray.open)
                systemTray.visible = false;
        }
    }

    Row {
        id: systemTrayRow;

        anchors.centerIn: parent;

        width: 0;
        opacity: 0;
        spacing: Config.rowSpacing;
        leftPadding: Config.widgetLeftRightPadding;
        rightPadding: Config.widgetLeftRightPadding;

        Behavior on opacity {
            OpacityAnimator { duration: Config.animationDuration; }
        }

        Behavior on width {
            NumberAnimation {
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;
            }
        }

        onImplicitWidthChanged: {
            if (systemTray.open)
                this.width = systemTray.implicitWidth = this.implicitWidth;
            else
                this.width = systemTray.implicitWidth = 0;
        }

        Instantiator {
            model: SystemTray.items.values;

            Image {
                id: systemTrayItem;

                required property SystemTrayItem modelData;

                parent: systemTrayRow;

                width: systemTray.smallButtonHeight;
                height: systemTray.smallButtonHeight;
                source: this.modelData.icon;

                ToolTip.delay: Config.hoverDelay;
                ToolTip.visible: systemTrayIcon.containsMouse && this.modelData.tooltipTitle != "";
                ToolTip.text: this.modelData.tooltipTitle;

                QsMenuAnchor {
                    id: systemTrayItemMenu;

                    anchor.item: systemTrayItem;

                    menu: systemTrayItem.modelData.menu;
                }

                MouseArea {
                    id: systemTrayIcon;

                    property bool horizontal;

                    function scrollingHorizontally(x: int): bool {
                        if (x > 0)
                        {
                            this.horizontal = true;

                            return true;
                        }
                        else
                        {
                            this.horizontal = false;

                            return false;
                        }
                    }

                    function handleScroll(wheel: WheelEvent): int {
                        var delta;

                        if (wheel.pixelDelta.x <= 0 && wheel.pixelDelta.y <= 0)
                            delta = wheel.angleDelta;
                        else
                            delta = wheel.pixelDelta;

                        return this.scrollingHorizontally(delta.x) ? delta.x : delta.y;
                    }

                    anchors.fill: parent;

                    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton;
                    hoverEnabled: true;
                    cursorShape: Qt.PointingHandCursor;

                    onClicked: (mouse) => {
                        switch (mouse.button) {
                            case Qt.LeftButton:
                                systemTrayItem.modelData.activate();

                                systemTray.toggle();

                                break;
                            case Qt.RightButton:
                                if (systemTrayItem.modelData.hasMenu)
                                    systemTrayItemMenu.open();

                                break;
                            case Qt.MiddleButton:
                                systemTrayItem.modelData.secondaryActivate();

                                break;
                            default:
                                throw "invalid button pressed";
                        }
                    }
                    onWheel: (wheel) => {
                        systemTrayItem.modelData.scroll(handleScroll(wheel), this.horizontal);
                    }
                }
            }
        }
    }
}
