import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Prefabs.Components
import qs.Prefabs.Layout
import qs.Modules.Settings.Pages.General
import qs.Modules.Settings.Pages.Appearance
import qs.Modules.Settings.Pages.Colors
import qs.Modules.Settings.Pages.StatusBar
import qs.Modules.Settings.Pages.Clock
import qs.Modules.Settings.Pages.Workspaces
import qs.Modules.Settings.Pages.SystemTray
import qs.Modules.Settings.Pages.OSD

Scope {
    Connections {
        target: SettingsSignals;

        function onSettingsButtonClicked() {
            settingsPersistentProperties.open = true;
        }
    }

    LazyLoader {
        active: settingsPersistentProperties.open;

        FloatingWindow {
            title: "ss Settings";
            minimumSize: Qt.size(1280, 720);
            maximumSize: this.minimumSize;

            onClosed: settingsPersistentProperties.open = false;

            Rectangle {
                id: settingsSidebar;

                implicitWidth: parent.width / 4;
                implicitHeight: parent.height;
                color: Config.colors.background.dark;

                Text {
                    id: settingsTitle;

                    anchors.horizontalCenter: parent.horizontalCenter;

                    font {
                        family: Config.options.general.font.family;
                        pixelSize: Config.options.general.font.hugeSize;
                    }

                    text: "Settings";
                    color: Utilities.contrastTextColor(settingsSidebar.color);
                    topPadding: 25;
                }

                SSHorizontalRule {
                    id: settingsHorizontalRule;

                    lastItem: settingsTitle;
                }

                ColumnLayout {
                    anchors {
                        top: settingsHorizontalRule.bottom;
                        topMargin: 25;
                        horizontalCenter: parent.horizontalCenter;
                    }

                    children: pageManager.buttons;

                    PageManager {
                        id: pageManager;

                        GeneralPageButton {}
                        AppearancePageButton {}
                        ColorsPageButton {}
                        StatusBarPageButton {}
                        ClockPageButton {}
                        WorkspacesPageButton {}
                        SystemTrayPageButton {}
                        OSDPageButton {}
                    }
                }
            }

            Rectangle {
                anchors.left: settingsSidebar.right;

                implicitWidth: parent.width - (settingsSidebar.width);
                implicitHeight: parent.height;
                color: Config.colors.background.normal;
                data: {
                    const component = Qt.createComponent(pageManager.current);
                    if (component.status === Component.Ready) {
                        component.createObject(this, {
                            width: this.implicitWidth,
                            height: this.implicitHeight
                        })
                    }
                }
            }
        }
    }

    PersistentProperties {
        id: settingsPersistentProperties;
        reloadableId: "Modules/Settings";

        property bool open: false;
    }

    GlobalShortcut {
        id: settingsGlobalShortcut;

        name: "openSettings";
        description: "Open ss settings.";
        appid: "ss";

        onPressed: {
            settingsPersistentProperties.open = true;
        }
    }
}
