import Quickshell.Widgets
import QtQuick
import qs.Common
import qs.Prefabs.Components

Item {
    id: textInputRoot;

    required property string title;
    required property string value;

    property alias tip: toolTip.information;

    width: parent.width;
    height: childrenRect.height;

    Text {
        id: titleText;

        anchors {
            left: parent.left;
            verticalCenter: backgroundClippingRectangle.verticalCenter;
        }

        font {
            family: Config.options.general.font.family;
            pixelSize: Config.options.general.font.bigSize;
        }
        text: textInputRoot.title;
        color: Utilities.contrastTextColor(Config.colors.background.normal);
    }

    SSToolTip {
        id: toolTip;

        anchors {
            left: titleText.right;
            verticalCenter: titleText.verticalCenter;
            leftMargin: 10;
        }
    }

    ClippingRectangle {
        id: backgroundClippingRectangle;

        anchors.right: parent.right;

        width: 500;
        height: textInput.height;
        color: Config.colors.background.dark;
        radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

        TextInput {
            id: textInput;

            font {
                family: Config.options.general.font.family;
                pixelSize: Config.options.general.font.normalSize;
            }
            width: 500;
            text: textInputRoot.value;
            color: Utilities.contrastTextColor(backgroundClippingRectangle.color);
            padding: 10;

            onAccepted: textInputRoot.value = this.text;

            HoverHandler {
                cursorShape: Qt.IBeamCursor;
            }
        }
    }
}
