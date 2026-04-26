import Quickshell.Widgets
import QtQuick
import qs.Common
import qs.Common.Components

Item {
    id: settingsTextInputRoot;

    required property string title;
    required property string value;

    property alias tip: infoBox.information;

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
        text: settingsTextInputRoot.title;
        color: Config.colors.general.foreground;
    }

    InfoBox {
        id: infoBox;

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
        color: Config.colors.general.secondaryBackgroundDarkened;
        radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

        TextInput {
            id: textInput;

            font {
                family: Config.options.general.font.family;
                pixelSize: Config.options.general.font.normalSize;
            }
            width: 500;
            text: settingsTextInputRoot.value;
            color: Config.colors.general.foreground;
            padding: 10;

            onAccepted: settingsTextInputRoot.value = this.text;

            HoverHandler {
                cursorShape: Qt.IBeamCursor;
            }
        }
    }
}
