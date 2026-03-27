import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import Quickshell.Widgets
import QtQuick
import QtQuick.Effects
import qs
import qs.Common
import qs.Widgets.PowerMenu

Scope {
    id: systemMenu;

    property bool open;
    required property SmallButton systemMenuButton;

    function changeBrightnessIcon(currentBrightness: int): string {
        if (currentBrightness <= 100 && currentBrightness > 66)
            return "root:/icons/brightness/brightness_full.svg";
        else if (currentBrightness <= 66 && currentBrightness > 33)
            return "root:/icons/brightness/brightness_half.svg";
        else if (currentBrightness <= 33 && currentBrightness > 1)
            return "root:/icons/brightness/brightness_low.svg";
        else
            return "root:/icons/brightness/brightness_none.svg";
    }

    signal toggle();

    onToggle: {
        if (this.open) {
            animateClose.start();
        }
        else {
            this.open = true;

            if (Utilities.checkStatusBarAtTop())
                systemMenuBody.y = systemMenuBody.topMargin
            else {
                systemMenuBody.y = Hyprland.focusedMonitor.height
                                 - systemMenuBody.implicitHeight
                                 - Config.statusBarHeight
                                 - systemMenuBody.topMargin;
            }
        }
    }

    PwObjectTracker {
        objects: [ Pipewire.defaultAudioSink ];
    }

    PanelWindow {
        id: systemMenuWindow;

        anchors {
            top: true;
            bottom: true;
            right: true;
            left: true;
        }
        margins {
            top: Utilities.checkStatusBarAtTop() ? Config.statusBarHeight : 0;
            bottom: Utilities.checkStatusBarAtBottom() ? Config.statusBarHeight : 0;
        }

        color: "transparent";
        exclusionMode: ExclusionMode.Ignore;
        WlrLayershell.layer: WlrLayer.Overlay;
        visible: systemMenu.open;

        MouseArea {
            anchors.fill: parent;

            onClicked: {
                if (Utilities.isMouseColliding(this, systemMenuBody)) {
                    if (systemMenu.open)
                        systemMenu.toggle();
                }
            }
        }

        RectangularShadow {
            anchors.fill: systemMenuBody;
            radius: Config.widgetBorderRadius;
            blur: 30;
            spread: 10;
            color: Qt.darker(systemMenuBody.color, 2);
        }

        ClippingRectangle {
            id: systemMenuBody;

            readonly property int topMargin: 10;
            readonly property int rightMargin: 10;

            anchors {
                right: parent.right;
                rightMargin: this.rightMargin;
            }

            implicitWidth: 350;
            implicitHeight: (this.topMargin * 4) + brightnessSlider.height + volumeSlider.height + powerButton.height;
            y: Utilities.checkStatusBarAtTop() ? -this.implicitHeight - Config.statusBarHeight
                                               : Hyprland.focusedMonitor.height;
            color: Config.colors.background;
            radius: Config.widgetBorderRadius;

            Behavior on y {
                NumberAnimation {
                    duration: Config.animationDuration;
                    easing.type: Config.animationEasingType;
                }
            }

            PropertyAnimation {
                id: animateClose;

                target: systemMenuBody;
                property: "y";
                from: Utilities.checkStatusBarAtTop() ? systemMenuBody.topMargin
                                                      : Hyprland.focusedMonitor.height
                                                       - systemMenuBody.implicitHeight
                                                       - Config.statusBarHeight
                                                       - systemMenuBody.topMargin;
                to: Utilities.checkStatusBarAtTop() ? -systemMenuBody.implicitHeight - Config.statusBarHeight
                                                    : Hyprland.focusedMonitor.height;
                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;

                onFinished: {
                    systemMenu.open = false;
                }
            }

            Slider {
                id: brightnessSlider;

                anchors {
                    horizontalCenter: parent.horizontalCenter;
                }

                iconSource: systemMenu.changeBrightnessIcon(parseInt(value));

                y: 10;

                Process {
                    id: maxBrightness;

                    property real brightness;

                    running: true;
                    command: [ "brightnessctl", "m" ];
                    stdout: StdioCollector {
                        onStreamFinished: {
                            maxBrightness.brightness = parseFloat(this.text);

                            currentBrightness.running = true;
                        }
                    }
                }

                Process {
                    id: currentBrightness;

                    running: false;
                    command: [ "brightnessctl", "g" ];
                    stdout: StdioCollector {
                        onStreamFinished: {
                            brightnessSlider.value = (parseFloat(this.text) / maxBrightness.brightness) * 100.0;
                            brightnessSlider.text = `${parseInt(brightnessSlider.value)}%`;
                        }
                    }
                }

                Process {
                    id: newBrightness;

                    property int brightness;

                    running: false;
                    command: [ "brightnessctl", "s", `${this.brightness}%` ];
                }

                slider {
                    onMoved: {
                        newBrightness.brightness = parseInt(slider.valueAt(slider.position));
                        newBrightness.running = true;

                        this.text = `${newBrightness.brightness}%`;
                        this.iconSource = systemMenu.changeBrightnessIcon(newBrightness.brightness);
                    }
                }
            }

            Slider {
                id: volumeSlider;

                property real volume: Pipewire.defaultAudioSink?.audio.volume;

                anchors {
                    horizontalCenter: brightnessSlider.horizontalCenter;
                    top: brightnessSlider.bottom;
                    topMargin: 10;
                }

                iconSource: Utilities.changeVolumeIcon();
                value: this.volume * 100.0;
                text: `${parseInt(this.volume * 100)}%`;

                slider {
                    onMoved: {
                        Pipewire.defaultAudioSink.audio.volume = parseFloat(slider.valueAt(slider.position) / 100.0);
                    }
                }
            }

            PowerButton {
                id: powerButton;

                readonly property int margin: 10;

                anchors {
                    top: volumeSlider.bottom;
                    right: parent.right;
                    topMargin: this.margin;
                    rightMargin: this.margin;
                }

                mouseArea {
                    onClicked: {
                        systemMenu.toggle();
                    }
                }
            }
        }
    }
}
