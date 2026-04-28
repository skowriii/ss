import Quickshell
import QtQuick
import QtQuick.Controls
import qs

Button {
    id: bigButton;

    property color backgroundColor: Config.colors.secondaryBackground;
    property color hoverBackgroundColor: Config.colors.hoverSecondaryBackground;

    property alias mouseArea: bigButtonMouseArea;

    function focusButton(): void {
        bigButtonBackground.color = this.hoverBackgroundColor;
    }

    function unfocusButton(): void {
        bigButtonBackground.color = this.backgroundColor;
    }

    implicitWidth: Config.bigButtonSize;
    implicitHeight: Config.bigButtonSize;

    icon {
        width: Config.fontSize * 2;
        height: Config.fontSize * 2;
    }

    background: Rectangle {
        id: bigButtonBackground;

        anchors.fill: parent;

        color: bigButton.backgroundColor;
        radius: Config.widgetBorderRadius;

        Behavior on color {
            ColorAnimation { duration: Config.animationDuration; }
        }
    }

    MouseArea {
        id: bigButtonMouseArea;

        anchors.fill: parent;

        acceptedButtons: Qt.LeftButton;
        cursorShape: Qt.PointingHandCursor;
        hoverEnabled: true;

        onEntered: {
            bigButton.focusButton();
        }

        onExited: {
            bigButton.unfocusButton();
        }
    }
}
