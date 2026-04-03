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
                    anchors.horizontalCenter: parent.horizontalCenter;

                    font {
                        family: Config.options.general.font.family;
                        pixelSize: Config.options.general.font.hugeSize;
                    }

                    text: "Settings";
                    color: Config.colors.general.foreground;
                    topPadding: 50;
                }

                ColumnLayout {
                    anchors {
                        horizontalCenter: parent.horizontalCenter;
                        verticalCenter: parent.verticalCenter;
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
