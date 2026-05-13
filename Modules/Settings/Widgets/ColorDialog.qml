import Quickshell.Widgets
import QtQuick
import QtQuick.Dialogs
import qs.Common
import qs.Prefabs.Components

Item {
    id: colorDialogRoot;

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

        text: colorDialogRoot.title;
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

    ColorDialog {
        id: colorDialog

        selectedColor: colorDialogRoot.value;

        onAccepted: {
            colorDialogRoot.value = selectedColor;

            colorPreview.border.color = Config.colors.general.inactive;
        }

        onRejected: colorPreview.border.color = Config.colors.general.inactive;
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

            width: parent.width - colorPreview.width - (colorPreview.anchors.rightMargin * 2);
            text: colorDialogRoot.value;
            color: Utilities.contrastTextColor(backgroundClippingRectangle.color);
            padding: 10;
            maximumLength: this.text.startsWith("#") ? 7 : 11;
            validator: RegularExpressionValidator {
                regularExpression: /^#[0-9a-fA-F]+|transparent$/
            }

            onAccepted: colorDialogRoot.value = this.text;

            HoverHandler {
                cursorShape: Qt.IBeamCursor;
            }
        }

        Rectangle {
            id: colorPreview;

            anchors {
                verticalCenter: parent.verticalCenter;
                right: parent.right;
                rightMargin: 10;
            }

            width: 40;
            height: parent.height - 10;
            color: colorDialogRoot.value;
            radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;
            border.width: 2;
            border.color: Config.colors.general.inactive;

            Behavior on border.color {
                ColorAnimation { duration: Config.options.appearance.animations.duration; }
            }

            MouseArea {
                anchors.fill: parent;

                cursorShape: Qt.PointingHandCursor;

                onClicked: {
                    colorPreview.border.color = Config.colors.border.active;

                    colorDialog.open();
                }
            }
        }
    }
}
