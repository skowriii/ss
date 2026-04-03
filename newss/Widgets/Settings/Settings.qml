import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Widgets.Settings
import qs.Widgets.Settings.Sections.General
import qs.Widgets.Settings.Sections.Appearance
import qs.Widgets.Settings.Sections.Colors
import qs.Widgets.Settings.Sections.StatusBar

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

                Rectangle {
                    id: settingsUnderbar;

                    anchors {
                        top: settingsTitle.bottom;
                        topMargin: 25;
                    }

                    implicitWidth: parent.width;
                    implicitHeight: 10;

                    color: Qt.darker(Config.colors.general.secondaryBackground, 1.25);
                }

                ColumnLayout {
                    anchors {
                        top: settingsUnderbar.bottom;
                        topMargin: 25;
                        horizontalCenter: parent.horizontalCenter;
                    }

                    children: sectionManager.sectionButtons;

                    SectionManager {
                        id: sectionManager;

                        GeneralSectionButton {}
                        AppearanceSectionButton {}
                        ColorsSectionButton {}
                        StatusBarSectionButton {}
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

        name: "opensettings";
        description: "Open ss settings.";
        appid: "ss";

        onPressed: {
            settingsPersistentProperties.open = true;
        }
    }
}
