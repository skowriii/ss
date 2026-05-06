import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import QtQuick
import QtQuick.Effects
import QtQuick.VectorImage
import qs.Common

LazyLoader {
    id: volumeRoot;

    active: Config.options.osd.volume.enabled && Pipewire.ready && Pipewire.defaultAudioSink?.ready;

    Scope {
        id: volumeScope;

        readonly property real margin: 50;

        property real volume: parseInt(Pipewire.defaultAudioSink?.audio?.volume * 100);

        property bool muted: Pipewire.defaultAudioSink?.audio?.muted;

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

                mainWindow.visible = true;

                background.opacity = 1;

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

            implicitWidth: background.width + 50;
            implicitHeight: background.height + 50;
            screen: Utilities.screenFor(Hyprland.focusedMonitor);
            exclusionMode: ExclusionMode.Ignore;
            color: "transparent";
            visible: false || background.opacity > 0;

            Rectangle {
                id: background;

                readonly property real margin: 10;

                anchors.centerIn: parent;

                width: icon.width + volumeText.width + (this.margin * 3);
                height: 50;
                color: Qt.alpha(Config.colors.background.normal, 0.75);
                radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;
                opacity: 0;

                Behavior on opacity {
                    OpacityAnimator { duration: Config.options.appearance.animations.duration; }
                }

                RectangularShadow {
                    anchors.fill: parent;

                    blur: 1.2 * 10; // 1.2 for CSS blur as per RectangularShadow docs
                    cached: true;
                    radius: background.radius;
                    spread: 10;
                    color: Qt.alpha("black", 0.75);
                    z: -100;
                }

                VectorImage {
                    id: icon;

                    anchors {
                        left: parent.left;
                        leftMargin: background.margin;
                        rightMargin: 5;
                        verticalCenter: parent.verticalCenter;
                    }

                    width: background.height;
                    height: background.height;
                    source: volumeScope.changeVolumeIcon();
                    asynchronousShapes: true;
                    preferredRendererType: VectorImage.CurveRenderer;
                }

                Text {
                    id: volumeText;

                    anchors {
                        right: parent.right;
                        rightMargin: background.margin;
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

                    onTriggered: background.opacity = 0;
                }
            }
        }
    }
}
