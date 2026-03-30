import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import qs.Common

Scope {
    LazyLoader {
        active: settingsPersistentProperties.open;

        FloatingWindow {
            title: "ss Settings";
            minimumSize: Qt.size(1280, 720);
            maximumSize: this.minimumSize;
            color: Config.colors.general.background;

            onClosed: {
                settingsPersistentProperties.open = false;
            }

            ClippingRectangle {
                implicitWidth: parent.width / 4;
                implicitHeight: parent.height;
                color: Config.colors.general.secondaryBackground;

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter;

                    font {
                        family: Config.options.general.font.family;
                        pixelSize: Config.options.general.font.hugeSize;
                    }

                    text: "Settings";
                    color: Config.colors.general.foreground;
                    topPadding: 50;
                }
                }
            }
        }
    }

    PersistentProperties {
        id: settingsPersistentProperties;
        reloadableId: "settingsPersistentProperties";

        property bool open: false;
    }

    GlobalShortcut {
        id: settingsGlobalShortcut;

        name: "opensettings";
        description: "Open ss settings.";
        appid: "ss";

        onPressed: {
            settingsPersistentProperties.open = true;
        }
    }
}
