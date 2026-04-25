import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Common.Components
import qs.Widgets.Settings
import qs.Widgets.Settings.Pages.General
import qs.Widgets.Settings.Pages.Appearance
import qs.Widgets.Settings.Pages.Colors
import qs.Widgets.Settings.Pages.GlobalShortcuts
import qs.Widgets.Settings.Pages.StatusBar
import qs.Widgets.Settings.Pages.Clock
import qs.Widgets.Settings.Pages.Workspaces

Scope {
    LazyLoader {
        active: settingsPersistentProperties.open;

        FloatingWindow {
            title: "ss Settings";
            minimumSize: Qt.size(1280, 720);
            maximumSize: this.minimumSize;

            onClosed: {
                settingsPersistentProperties.open = false;
            }

            ClippingRectangle {
                id: settingsSidebar;

                implicitWidth: parent.width / 4;
                implicitHeight: parent.height;
                color: Config.colors.general.secondaryBackground;

                Text {
                    id: settingsTitle;

                    anchors.horizontalCenter: parent.horizontalCenter;

                    font {
                        family: Config.options.general.font.family;
                        pixelSize: Config.options.general.font.hugeSize;
                    }

                    text: "Settings";
                    color: Config.colors.general.foreground;
                    topPadding: 25;
                }

                HorizontalRule {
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
                        GlobalShortcutsPageButton {}
                        StatusBarPageButton {}
                        ClockPageButton {}
                        WorkspacesPageButton {}
                    }
                }
            }

            ClippingRectangle {
                anchors.left: settingsSidebar.right;

                implicitWidth: parent.width - (settingsSidebar.width);
                implicitHeight: parent.height;
                color: Config.colors.general.background;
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
        reloadableId: "Widgets/Settings/Settings";

        property bool open: false;
    }

    GlobalShortcut {
        id: settingsGlobalShortcut;

        name: "openSettings";
        description: "Open ss settings.";
        appid: "ss";

        onPressed: {
            if (Config.options.globalShortcuts.openSettings)
                settingsPersistentProperties.open = true;
        }
    }
}
