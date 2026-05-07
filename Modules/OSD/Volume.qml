import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import QtQuick
import QtQuick.Effects
import QtQuick.VectorImage
import qs.Common
import qs.Prefabs.Animations

LazyLoader {
    id: volumeRoot;

    active: Config.options.osd.volume.enabled && Pipewire.ready && Pipewire.defaultAudioSink?.ready;

    Scope {
        id: volumeScope;

        readonly property real margin: 50;

        property real volume: parseInt(Pipewire.defaultAudioSink?.audio?.volume * 100);

        property bool muted: Pipewire.defaultAudioSink?.audio?.muted;
        property bool show: false;

        function changeVolumeIcon(): string {
            if (volumeScope.muted)
                return "root:/Icons/volume/volume_muted.svg";
            else if (volumeScope.volume === 0)
                return "root:/Icons/volume/volume_zero.svg";
            else if (volumeScope.volume > 0 && volumeScope.volume < 33)
                return "root:/Icons/volume/volume_low.svg";
            else if (volumeScope.volume >= 33 && volumeScope.volume < 66)
                return "root:/Icons/volume/volume_medium.svg";
            else
                return "root:/Icons/volume/volume_high.svg";
        }

        Connections {
            target: Pipewire.defaultAudioSink?.audio;

            function onVolumeChanged() {
                icon.source = volumeScope.changeVolumeIcon();

                backgroundFadeOut.stop();

                backgroundFadeIn.start();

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

                width: icon.width + volumeText.width + (this.margin * 3);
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
                        rightMargin: 5;
                        verticalCenter: parent.verticalCenter;
                    }

                    width: backgroundRectangle.height;
                    height: backgroundRectangle.height;
                    source: volumeScope.changeVolumeIcon();
                    asynchronousShapes: true;
                    preferredRendererType: VectorImage.CurveRenderer;
                }

                Text {
                    id: volumeText;

                    anchors {
                        right: parent.right;
                        rightMargin: backgroundRectangle.margin;
                        leftMargin: 5;
                        verticalCenter: parent.verticalCenter;
                    }

                    font {
                        family: Config.options.general.font.family;
                        pixelSize: Config.options.general.font.normalSize;
                    }
                    text: `${volumeScope.volume}%`;
                    color: Config.colors.general.text;
                }

                Timer {
                    id: toggleTimeout;

                    interval: Config.options.osd.volume.hideTimeout;

                    onTriggered: {
                        backgroundFadeIn.stop();

                        backgroundFadeOut.start();
                    }
                }
            }
        }
    }
}
