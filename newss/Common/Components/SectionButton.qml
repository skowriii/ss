import Quickshell.Widgets
import QtQuick
import qs.Common

Item {
    id: sectionButtonRoot;

    required property string sectionName;

    property bool selected: false;

    implicitWidth: sectionButtonBody.implicitWidth;
    implicitHeight: sectionButtonBody.implicitHeight;

    ClippingRectangle {
        id: sectionButtonBody;

        width: parent.width;
        height: parent.height;
        implicitWidth: 250;
        implicitHeight: 50;
        color: Config.colors.button.background;
        radius: Config.options.appearance.cornerRadius;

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

            text: sectionButtonRoot.sectionName;
            color: Config.colors.general.foreground;
        }

        MouseArea {
            anchors.fill: parent;

            acceptedButtons: Qt.LeftButton;
            cursorShape: Qt.PointingHandCursor;
            hoverEnabled: true;

            onClicked: {
                sectionButtonBody.color = Config.colors.button.selected;

                sectionButtonRoot.selected = true;
            }
            onEntered: {
                if (sectionButtonRoot.selected === false)
                    sectionButtonBody.color = Config.colors.button.hovered;
            }
            onExited: {
                if (sectionButtonRoot.selected === false)
                    sectionButtonBody.color = Config.colors.button.background;
            }
        }
    }
}
