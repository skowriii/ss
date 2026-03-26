import Quickshell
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

    PanelWindow {
        id: detailedView;

        anchors {
            top: true;
            left: true;
            right: true;
            bottom: true;
        }
        margins {
            top: Utilities.checkStatusBarAtTop() ? Config.statusBarHeight : 0;
            bottom: Utilities.checkStatusBarAtBottom() ? Config.statusBarHeight : 0;
        }

        color: "transparent";
        visible: false;
    }
}
