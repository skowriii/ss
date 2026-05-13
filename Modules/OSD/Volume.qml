import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import QtQuick
import QtQuick.Effects
import QtQuick.VectorImage
import QtQuick.Controls
import qs.Common
import qs.Prefabs.Behaviors

LazyLoader {
    id: volumeRoot;

    active: Config.options.osd.volume.enabled;

    Scope {
        id: volumeScope;

        readonly property real margin: 50;
        property real volume: parseInt(Pipewire.defaultAudioSink?.audio.volume * 100);

        property bool muted: Pipewire.defaultAudioSink?.audio.muted;
        property bool show: false;

        function changeVolumeIcon(): string {
            if (volumeScope.muted) {
                return "root:/Icons/volume/volume_muted.svg";
            }
            else if (volumeScope.volume === 0) {
                return "root:/Icons/volume/volume_zero.svg";
            }
            else if (volumeScope.volume > 0 && volumeScope.volume < 33) {
                return "root:/Icons/volume/volume_low.svg";
            }
            else if (volumeScope.volume >= 33 && volumeScope.volume < 66) {
                return "root:/Icons/volume/volume_medium.svg";
            }

            return "root:/Icons/volume/volume_high.svg";
        }

        Connections {
            target: Pipewire.defaultAudioSink?.audio;

            function onVolumeChanged() {
                if (!volumeScope.show) {
                    backgroundFadeOut.stop();

                    backgroundFadeIn.start();
                }

                toggleTimeout.restart();
            }

            function onMutedChanged() {
                onVolumeChanged();
            }
        }

        PwObjectTracker { objects: [Pipewire.defaultAudioSink]; }

        PanelWindow {
            id: mainWindow;

            anchors {
                top: Config.options.statusBar.position === "bottom";
                bottom: Config.options.statusBar.position === "top";
            }
            margins {
                top: Config.options.statusBar.position === "bottom" ? volumeScope.margin : 0;
                bottom: Config.options.statusBar.position === "top" ? volumeScope.margin : 0;
            }

            WlrLayershell.namespace: "ss:osd:volume";
            WlrLayershell.layer: WlrLayer.Overlay;

            implicitWidth: backgroundRectangle.width + 50;
            implicitHeight: backgroundRectangle.height + 50;
            screen: Utilities.screenFor(Hyprland.focusedMonitor);
            exclusionMode: ExclusionMode.Ignore;
            color: "transparent";
            visible: volumeScope.show;

            Rectangle {
                id: backgroundRectangle;

                readonly property real margin: 10;

                anchors.centerIn: parent;

                width: {
                    if (Config.options.osd.volume.style === "full")
                        return icon.width + slider.width + volumeText.width + (this.margin * 4);
                    else
                        return icon.width + volumeText.width + (this.margin * 3);
                }
                height: 50;
                color: Qt.alpha(Config.colors.background.normal, 0.75);
                radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;
                opacity: 0;

                OpacityAnimator {
                    id: backgroundFadeIn;

                    target: backgroundRectangle;
                    from: this.target.opacity;
                    to: 1;

                    onStarted: volumeScope.show = true;
                }

                OpacityAnimator {
                    id: backgroundFadeOut;

                    target: backgroundRectangle;
                    from: this.target.opacity;
                    to: 0;

                    onFinished: volumeScope.show = false;
                }

                RectangularShadow {
                    anchors.fill: parent;

                    blur: 1.2 * 10; // 1.2 for CSS blur as per RectangularShadow docs
                    radius: backgroundRectangle.radius;
                    spread: 10;
                    color: Qt.alpha("black", 0.75);
                    z: -100;
                }

                VectorImage {
                    id: icon;

                    anchors {
                        left: parent.left;
                        leftMargin: backgroundRectangle.margin;
                        rightMargin: backgroundRectangle.margin;
                        verticalCenter: parent.verticalCenter;
                    }

                    width: 32;
                    height: this.width;
                    source: volumeScope.changeVolumeIcon();
                    asynchronousShapes: true;
                    preferredRendererType: VectorImage.CurveRenderer;

                    Fade on source {}
                }

                MultiEffect {
                    anchors.fill: icon;

                    source: icon;
                    colorization: 1.0;
                    colorizationColor: Utilities.contrastTextColor(backgroundRectangle.color);
                }

                Loader {
                    id: slider;

                    anchors.centerIn: parent;

                    active: Config.options.osd.volume.style === "full";
                    sourceComponent: Component {
                        Slider {
                            id: _slider;

                            value: Pipewire.defaultAudioSink?.audio.volume;
                            background: Rectangle {
                                x: _slider.leftPadding;
                                y: _slider.topPadding + (_slider.availableHeight / 2) - (height / 2);
                                implicitWidth: 200;
                                implicitHeight: 5;
                                width: _slider.availableWidth;
                                height: implicitHeight;
                                radius: Config.options.appearance.rounding.enabled
                                      ? Config.options.appearance.rounding.cornerRadius
                                      : 0;
                                color: Config.colors.general.inactive;

                                Rectangle {
                                    width: _slider.visualPosition * parent.width;
                                    height: parent.height;
                                    color: Config.colors.general.foreground;
                                    radius: Config.options.appearance.rounding.enabled
                                          ? Config.options.appearance.rounding.cornerRadius
                                          : 0;
                                }
                            }
                            handle: Rectangle {
                                implicitWidth: 0;
                                implicitHeight: this.implicitWidth;
                            }
                        }
                    }
                }

                Text {
                    id: volumeText;

                    anchors {
                        right: parent.right;
                        rightMargin: backgroundRectangle.margin;
                        leftMargin: backgroundRectangle.margin;
                        verticalCenter: parent.verticalCenter;
                    }

                    font {
                        family: Config.options.general.font.family;
                        pixelSize: Config.options.general.font.normalSize;
                    }
                    text: `${volumeScope.volume}%`;
                    color: Utilities.contrastTextColor(backgroundRectangle.color);
                }
            }

            Timer {
                id: toggleTimeout;

                interval: Config.options.osd.hideTimeout;

                onTriggered: {
                    backgroundFadeIn.stop();

                    backgroundFadeOut.start();
                }
            }
        }
    }
}
