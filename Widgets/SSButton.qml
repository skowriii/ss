import Quickshell.Widgets
import QtQuick
import QtQuick.VectorImage
import QtQuick.Effects
import qs.Common

Rectangle {
    id: buttonRoot;

    property string text;
    property string iconSource;

    readonly property Item activeImage: {
        if (buttonImage.active)
            return buttonImage;
        else if (buttonVectorImage.active)
            return buttonVectorImage;
    }

    signal clicked(mouse: MouseEvent);

    width: {
        if (this.text !== "")
            return buttonText.width;
        else
            return this.activeImage.width * 2;
    }
    height: {
        if (this.text !== "")
            return buttonText.height;
        else
            return Config.options.statusBar.height * 0.8;
    }
    color: Config.colors.general.inactive;
    radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

    Behavior on color {
        ColorAnimation { duration: Config.options.appearance.animations.duration; }
    }

    Loader {
        id: buttonText;

        anchors.centerIn: parent;

        active: buttonRoot.text !== "" && buttonRoot.iconSource === "";
        sourceComponent: Component {
            Text {
                font {
                    family: Config.options.general.font.family;
                    pixelSize: Config.options.general.font.normalSize;
                }
                text: buttonRoot.text;
                color: Config.colors.general.foreground;
                padding: 10;
            }
        }
    }

    Loader {
        id: buttonImage;

        anchors.centerIn: parent;

        width: Config.options.statusBar.height * 0.5;
        height: this.width;
        active: !buttonRoot.iconSource.endsWith(".svg");
        sourceComponent: Component {
            IconImage { source: buttonRoot.iconSource; }
        }
    }

    Loader {
        id: buttonVectorImage;

        anchors.centerIn: parent;

        width: Config.options.statusBar.height * 0.5;
        height: this.width;
        active: buttonRoot.iconSource.endsWith(".svg");
        sourceComponent: Component {
            VectorImage {
                source: buttonRoot.iconSource;
                asynchronousShapes: true;
                preferredRendererType: VectorImage.CurveRenderer;
            }
        }
    }

    MultiEffect {
        anchors.fill: buttonRoot.activeImage;

        source: buttonRoot.activeImage;
        colorization: 1.0;
        colorizationColor: Config.colors.general.foreground;
    }

    MouseArea {
        id: buttonMouseArea;

        anchors.fill: parent;

        hoverEnabled: true;
        cursorShape: Qt.PointingHandCursor;

        onClicked: mouse => buttonRoot.clicked(mouse);
        onEntered: buttonRoot.color = Config.colors.general.hovered;
        onExited: buttonRoot.color = Config.colors.general.inactive;
    }
}
