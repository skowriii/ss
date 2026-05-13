import Quickshell.Widgets
import QtQuick
import qs.Common

Rectangle {
    id: pageButtonRoot;

    required property string name;

    property bool selected: false;

    signal pageSelected(name: string);

    implicitWidth: 250;
    implicitHeight: 50;
    color: Config.colors.button.background;
    radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

    Behavior on color {
        ColorAnimation { duration: Config.options.appearance.animations.duration; }
    }

    Text {
        anchors.centerIn: parent;

        font {
            family: Config.options.general.font.family;
            pixelSize: Config.options.general.font.bigSize;
        }

        text: pageButtonRoot.name;
        color: Utilities.contrastTextColor(pageButtonRoot.color);
    }

    MouseArea {
        anchors.fill: parent;

        acceptedButtons: Qt.LeftButton;
        cursorShape: Qt.PointingHandCursor;
        hoverEnabled: true;

        onClicked: {
            pageButtonRoot.pageSelected(pageButtonRoot.name);
        }
        onEntered: {
            if (pageButtonRoot.selected === false)
                pageButtonRoot.color = Config.colors.general.hovered;
        }
        onExited: {
            if (pageButtonRoot.selected === false)
                pageButtonRoot.color = Config.colors.button.background;
        }
    }
}
