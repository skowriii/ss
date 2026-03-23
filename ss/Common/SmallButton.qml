import Quickshell
import QtQuick
import QtQuick.Controls
import qs

Button {
    id: smallButton;

    property string backgroundColor: Config.colors.secondaryBackground;
    property string hoverBackgroundColor: Config.colors.hoverSecondaryBackground;
    property int topLeftRadius: Config.widgetBorderRadius;
    property int topRightRadius: Config.widgetBorderRadius;
    property int bottomLeftRadius: Config.widgetBorderRadius;
    property int bottomRightRadius: Config.widgetBorderRadius;

    property alias mouseArea: smallButtonMouseArea;

    font.pixelSize: Config.fontSize;

    icon {
        width: Config.smallButtonIconSize;
        height: Config.smallButtonIconSize;
    }

    background: Rectangle {
        id: smallButtonBackground;

        anchors.verticalCenter: smallButton.verticalCenter;

        implicitWidth: Config.fontSize * 2;
        implicitHeight: Config.fontSize * 1.5 - 1;
        color: smallButton.backgroundColor;
        topLeftRadius: smallButton.topLeftRadius;
        topRightRadius: smallButton.topRightRadius;
        bottomLeftRadius: smallButton.bottomLeftRadius;
        bottomRightRadius: smallButton.bottomRightRadius;

        Behavior on color {
            ColorAnimation { duration: Config.animationDuration; }
        }

        Behavior on topLeftRadius {
            NumberAnimation {
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;
            }
        }

        Behavior on topRightRadius {
            NumberAnimation {
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;
            }
        }

        Behavior on bottomLeftRadius {
            NumberAnimation {
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;
            }
        }

        Behavior on bottomRightRadius {
            NumberAnimation {
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;
            }
        }
    }

    MouseArea {
        id: smallButtonMouseArea;

        anchors.fill: smallButton;
        acceptedButtons: Qt.LeftButton;
        cursorShape: Qt.PointingHandCursor;
        hoverEnabled: true;

        onEntered: {
            smallButtonBackground.color = smallButton.hoverBackgroundColor;
        }
        onExited: {
            smallButtonBackground.color = smallButton.backgroundColor;
        }
    }
}
