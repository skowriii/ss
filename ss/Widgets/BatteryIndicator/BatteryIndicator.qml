import Quickshell
import Quickshell.Services.UPower
import Quickshell.Widgets
import QtQuick
import QtQuick.Effects
import qs
import qs.Common

ClippingRectangle {
    id: batteryIndicator;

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
        source: Utilities.changeBatteryIcon();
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
