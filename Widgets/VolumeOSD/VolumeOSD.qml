import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Widgets
import QtQuick
import qs
import qs.Common

// Thanks to: https://git.outfoxxed.me/quickshell/quickshell-examples/src/branch/master/volume-osd/shell.qml

Scope {
    id: volumeOSDScope;

    property bool showOSD: false;
    property url iconSource: "";
    property string mutedText: "";
    property real opacity: 0;

    PwObjectTracker {
        objects: [ Pipewire.defaultAudioSink ];
    }

    Connections {
        target: Pipewire.defaultAudioSink?.audio;
        function onVolumeChanged() {
            volumeOSDScope.iconSource = Utilities.changeVolumeIcon();

            if (Pipewire.defaultAudioSink?.audio.muted)
                volumeOSDScope.mutedText = "Muted";
            else
                volumeOSDScope.mutedText = "";

            volumeOSDScope.showOSD = true;
            volumeOSDScope.opacity = 1;

            delayOpacity.restart();
        }
        function onMutedChanged() {
            onVolumeChanged();
        }
    }

    Timer {
        id: delayOpacity;

        interval: 2500;

        onTriggered: {
            volumeOSDScope.opacity = 0;

            delayToggle.start();
        }
    }

    Timer {
        id: delayToggle;

        interval: Config.animationDuration;

        onTriggered: volumeOSDScope.showOSD = false;
    }

    LazyLoader {
        id: volumeOSDLoader;

        active: volumeOSDScope.showOSD;

        PanelWindow {
            id: volumeOSDWindow;

            readonly property int margin: 25;

            anchors {
                right: true;
                bottom: true;
            }

            margins {
                right: this.margin;
                bottom: this.margin;
            }

            exclusiveZone: 0;
            implicitWidth: 200;
            implicitHeight: 250;
            color: "transparent";
            mask: Region {}

            Rectangle {
                anchors.fill: parent;
                radius: Config.widgetBorderRadius;
                color: Qt.rgba(Config.colors.background.r,
                               Config.colors.background.g,
                               Config.colors.background.b,
                               0.5);
                opacity: volumeOSDScope.opacity;

                Behavior on opacity {
                    OpacityAnimator { duration: Config.animationDuration; }
                }

                IconImage {
                    anchors {
                        horizontalCenter: parent.horizontalCenter;
                        top: parent.top;
                        topMargin: volumeOSDWindow.margin;
                    }

                    implicitSize: 128;

                    source: volumeOSDScope.iconSource;
                }

                Text {
                    anchors {
                        horizontalCenter: parent.horizontalCenter;
                        bottom: parent.bottom;
                        bottomMargin: volumeOSDWindow.margin;
                    }

                    font.pixelSize: 36;
                    text: volumeOSDScope.mutedText || `${parseInt(Pipewire.defaultAudioSink?.audio.volume * 100)}%`;
                    color: Config.colors.foreground;
                }
            }
        }
    }
}
