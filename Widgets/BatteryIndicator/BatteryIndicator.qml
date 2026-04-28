import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.UPower
import Quickshell.Widgets
import QtQuick
import QtQuick.Effects
import qs
import qs.Common

ClippingRectangle {
    id: batteryIndicator;

    function changeBatteryIcon(): string {
        var charging = UPower.displayDevice.state === UPowerDeviceState.Charging ? "charging" : "discharging";
        var percentage = parseInt(UPower.displayDevice.percentage * 100)

        if (UPower.displayDevice.state === UPowerDeviceState.FullyCharged)
            return "root:/icons/battery/discharging/battery_full.svg";
        else if (UPower.displayDevice.state === UPowerDeviceState.Empty)
            return `root:/icons/battery/${charging}/battery_empty.svg`;
        else if (UPower.displayDevice.state === UPowerDeviceState.Unknown)
            return "root:/icons/battery/battery_unknown.svg";

        if (percentage <= 100 && percentage > 75)
            return `root:/icons/battery/${charging}/battery_full.svg`;
        else if (percentage <= 75 && percentage > 50)
            return `root:/icons/battery/${charging}/battery_three_quarters.svg`;
        else if (percentage <= 50 && percentage > 25)
            return `root:/icons/battery/${charging}/battery_half.svg`;
        else if (percentage <= 25 && percentage > 0)
            return `root:/icons/battery/${charging}/battery_quarter.svg`;
    }

    function humanizeState(): string {
        switch (UPower.displayDevice.state) {
            case UPowerDeviceState.Charging: // 1
                return "Charging";
            case UPowerDeviceState.Discharging: // 2
                return "Discharging";
            case UPowerDeviceState.Empty: // 3
                return "Empty";
            case UPowerDeviceState.FullyCharged: // 4
                return "Fully Charged";
            case UPowerDeviceState.PendingCharge: // 5
                return "Pending Charge";
            case UPowerDeviceState.PendingDischarge: // 6
                return "Pending Discharge";
            default: // 0
                return "Unknown";
        }
    }

    function timeToFullOrEmpty(): string {
        if (UPower.displayDevice.state === UPowerDeviceState.Charging) {
            const hours = ` ${parseInt(UPower.displayDevice.timeToFull / 3600.0)}h`;
            const minutes = ` ${parseInt(UPower.displayDevice.timeToFull / 60.0)}m`;

            return `Time To Full:${UPower.displayDevice.timeToFull >= 3600.0 ? hours : ""}${minutes}`;
        } else if (UPower.displayDevice.state === UPowerDeviceState.Discharging) {
            const hours = ` ${parseInt(UPower.displayDevice.timeToEmpty / 3600.0)}h`;
            const minutes = ` ${parseInt(UPower.displayDevice.timeToEmpty / 60.0)}m`;

            return `Time To Empty:${UPower.displayDevice.timeToEmpty >= 3600.0 ? hours : ""}${minutes}`;
        }

        return "";
    }

    implicitWidth: batteryIcon.implicitWidth
                 + Config.rowSpacing
                 + batteryPercentage.implicitWidth
                 + (Config.widgetLeftRightPadding * 2);
    implicitHeight: batteryPercentage.implicitHeight;
    color: Config.colors.secondaryBackground;
    radius: Config.widgetBorderRadius;

    Behavior on implicitWidth {
        NumberAnimation { duration: Config.animationDuration; }
    }

    IconImage {
        id: batteryIcon;

        anchors {
            verticalCenter: parent.verticalCenter;
            right: batteryPercentage.left;
        }

        width: Config.smallButtonIconSize;
        height: Config.smallButtonIconSize;
        source: batteryIndicator.changeBatteryIcon();
    }

    MultiEffect {
        anchors.fill: batteryIcon;

        source: batteryIcon;
        colorization: 1.0;
        colorizationColor: Config.colors.foreground;
    }

    Text {
        id: batteryPercentage;

        anchors.right: parent.right;

        font.pixelSize: Config.fontSize;
        text: `${parseInt(UPower.displayDevice.percentage * 100)}%`;
        color: Config.colors.foreground;
        topPadding: Config.widgetTopBottomPadding;
        bottomPadding: Config.widgetTopBottomPadding;
        leftPadding: Config.widgetLeftRightPadding;
        rightPadding: Config.widgetLeftRightPadding;
    }

    MouseArea {
        id: batteryIndicatorMouseArea;

        anchors.fill: parent;

        hoverEnabled: true;
        acceptedButtons: Qt.NoButton;

        onEntered: {
            detailedView.visible = true;

            detailedViewShowTimer.start();
        }
        onExited: {
            detailedViewHideAnimation.start();
        }
    }

    Timer {
        id: detailedViewShowTimer;

        interval: Config.hoverDelay;

        onTriggered: {
            if (batteryIndicatorMouseArea.containsMouse) {
                detailedViewShowAnimation.start();
            }
        }
    }

    PanelWindow {
        id: detailedView;

        readonly property real batteryIndicatorCenter: batteryIndicator.x + (batteryIndicator.implicitWidth / 2);

        anchors {
            top: true;
            left: true;
            right: true;
            bottom: true;
        }

        color: "transparent";
        visible: false;

        RectangularShadow {
            anchors.fill: detailedViewRectangle;
            radius: Config.widgetBorderRadius;
            blur: 30;
            spread: 10;
            color: Qt.darker(detailedViewRectangle.color, 2);
        }

        Rectangle {
            id: detailedViewRectangle;

            y: Utilities.checkStatusBarAtTop() ? -detailedViewRectangle.height - 50
                                               : Hyprland.focusedMonitor?.height + detailedViewRectangle.height
            x: detailedView.batteryIndicatorCenter - (this.implicitWidth / 2) > Hyprland.focusedMonitor?.width
             ? detailedView.batteryIndicatorCenter - (this.implicitWidth / 2)
             : Hyprland.focusedMonitor?.width - this.implicitWidth - Config.widgetLeftRightPadding;
            implicitWidth: Utilities.getLongestText([
                                detailedViewHealthPercentageText,
                                detailedViewStateText,
                                detailedViewTimeToFullOrEmpty,
                            ]).contentWidth
                         + (Config.widgetLeftRightPadding * 2);
            implicitHeight: detailedViewHealthPercentageText.contentHeight
                          + detailedViewStateText.contentHeight
                          + detailedViewTimeToFullOrEmpty.contentHeight
                          + (Config.widgetTopBottomPadding * 6);
            radius: Config.widgetBorderRadius;
            color: Config.colors.background;
            visible: true;

            PropertyAnimation {
                id: detailedViewShowAnimation;

                target: detailedViewRectangle;
                property: "y";
                to: Utilities.checkStatusBarAtTop() ? 10
                                                    : Hyprland.focusedMonitor?.height
                                                    - Config.statusBarHeight
                                                    - detailedViewRectangle.implicitHeight
                                                    - 10;
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;
            }

            PropertyAnimation {
                id: detailedViewHideAnimation;

                target: detailedViewRectangle;
                property: "y";
                to: Utilities.checkStatusBarAtTop() ? -detailedViewRectangle.height - 50
                                                    : Hyprland.focusedMonitor?.height + detailedViewRectangle.height;
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;

                onFinished: {
                    detailedView.visible = false;
                }
            }

            Text {
                id: detailedViewHealthPercentageText

                anchors.top: parent.top;

                visible: UPower.displayDevice.healthSupported;
                text: `Health: ${UPower.displayDevice.healthPercentage}%`;
                font.pixelSize: Config.fontSize;
                color: Config.colors.foreground;
                topPadding: Config.widgetTopBottomPadding;
                leftPadding: Config.widgetLeftRightPadding;
                bottomPadding: Config.widgetTopBottomPadding;
                rightPadding: Config.widgetLeftRightPadding;
            }

            Text {
                id: detailedViewStateText;

                anchors.top: detailedViewHealthPercentageText.visible === true ? detailedViewHealthPercentageText.bottom
                                                                               : parent.top;

                text: `State: ${batteryIndicator.humanizeState()}`;
                font.pixelSize: Config.fontSize;
                color: Config.colors.foreground;
                topPadding: Config.widgetTopBottomPadding;
                leftPadding: Config.widgetLeftRightPadding;
                bottomPadding: Config.widgetTopBottomPadding;
                rightPadding: Config.widgetLeftRightPadding;
            }

            Text {
                id: detailedViewTimeToFullOrEmpty;

                anchors.top: detailedViewStateText.bottom;

                text: batteryIndicator.timeToFullOrEmpty();
                font.pixelSize: Config.fontSize;
                color: Config.colors.foreground;
                topPadding: Config.widgetTopBottomPadding;
                leftPadding: Config.widgetLeftRightPadding;
                bottomPadding: Config.widgetTopBottomPadding;
                rightPadding: Config.widgetLeftRightPadding;
            }
        }
    }
}
