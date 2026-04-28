import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import qs

ClippingRectangle {
    id: sliderRoot;

    property string iconSource;
    property string text;
    property real from: 0;
    property real value: from;
    property real to: 100;

    readonly property int padding: 10;

    property alias slider: _slider;

    function hasIcon(): bool {
        return this.iconSource != "";
    }

    function hasText(): bool {
        return this.text != "";
    }

    implicitWidth: (this.hasIcon() ? sliderIcon.implicitWidth : 0)
                 + _slider.implicitWidth
                 + (this.hasText() ? Config.fontSize * 2 + this.padding * 2 : 0)
                 + (this.padding * 2);
    implicitHeight: Config.fontSize * 2;
    radius: Config.widgetBorderRadius;
    color: Config.colors.secondaryBackground;

    Behavior on implicitWidth {
        NumberAnimation { duration: Config.animationDuration; }
    }

    Image {
        id: sliderIcon;

        anchors {
            verticalCenter: parent.verticalCenter;
            right: _slider.left;
            rightMargin: sliderRoot.padding;
        }

        width: Config.fontSize;
        height: Config.fontSize;
        source: sliderRoot.iconSource;
        visible: sliderRoot.hasIcon();
    }

    MultiEffect {
        anchors.fill: sliderIcon;

        source: sliderIcon;
        colorization: 1.0;
        colorizationColor: Config.colors.foreground;
    }

    Slider {
        id: _slider;

        anchors.verticalCenter: parent.verticalCenter;

        x: {
            if (sliderRoot.hasIcon())
                return sliderIcon.width + (sliderRoot.padding * 2);
            else
                return sliderRoot.padding;
        }
        implicitWidth: 200;
        from: sliderRoot.from;
        value: sliderRoot.value;
        to: sliderRoot.to;
        background: ClippingRectangle {
            anchors.centerIn: parent;

            implicitWidth: _slider.width;
            height: 10;
            radius: Config.widgetBorderRadius;
            color: Config.colors.hoverSecondaryBackground;

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter;

                width: _slider.visualPosition * parent.width;
                height: parent.width;
                radius: Config.widgetBorderRadius;
                color: Config.colors.secondaryForeground;
            }
        }
        handle: Rectangle {
            x: _slider.visualPosition * (_slider.implicitWidth - this.width);
            implicitWidth: Config.fontSize;
            implicitHeight: Config.fontSize;
            radius: Config.widgetBorderRadius;
            color: _slider.pressed ? Config.colors.hoverForeground: Config.colors.foreground;

            Behavior on color {
                ColorAnimation { duration: Config.animationDuration; }
            }
        }
    }

    Text {
        id: sliderText;

        anchors {
            verticalCenter: parent.verticalCenter;
            left: _slider.right;
            leftMargin: sliderRoot.padding;
        }

        text: sliderRoot.text;
        font.pixelSize: Config.fontSize;
        color: Config.colors.foreground;
        visible: sliderRoot.hasText();
    }
}
