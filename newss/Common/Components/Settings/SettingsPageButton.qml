import Quickshell.Widgets
import QtQuick
import qs.Common

ClippingRectangle {
    id: settingsPageButtonRoot;

    required property string name;

    property bool selected: false;

    signal pageSelected(name: string);

    implicitWidth: 250;
    implicitHeight: 50;
    color: Config.colors.button.background;
    radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

    Behavior on color {
        ColorAnimation {
            duration: Config.options.appearance.animations.duration;
        }
    }

    Text {
        anchors {
            horizontalCenter: parent.horizontalCenter;
            verticalCenter: parent.verticalCenter;
        }

        font {
            family: Config.options.general.font.family;
            pixelSize: Config.options.general.font.bigSize;
        }

        text: settingsPageButtonRoot.name;
        color: Config.colors.general.foreground;
    }

    MouseArea {
        anchors.fill: parent;

        acceptedButtons: Qt.LeftButton;
        cursorShape: Qt.PointingHandCursor;
        hoverEnabled: true;

        onClicked: {
            settingsPageButtonRoot.pageSelected(settingsPageButtonRoot.name);
        }
        onEntered: {
            if (settingsPageButtonRoot.selected === false)
                settingsPageButtonRoot.color = Config.colors.button.hovered;
        }
        onExited: {
            if (settingsPageButtonRoot.selected === false)
                settingsPageButtonRoot.color = Config.colors.button.background;
        }
    }
}
