import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Common
import qs.Modules.Settings

LazyLoader {
    id: statusBarRoot;

    readonly property int spacing: 10;

    active: !Hyprland.focusedWorkspace?.activeToplevel?.wayland?.fullscreen;

    Variants {
        model: Quickshell.screens;

        PanelWindow {
            default property ShellScreen modelData;

            anchors {
                top: Config.options.statusBar.position === "top" ? true : false;
                left: true;
                bottom: Config.options.statusBar.position === "bottom" ? true : false;
                right: true;
            }

            WlrLayershell.namespace: "ss:statusBar";

            color: Config.colors.background.normal;
            screen: modelData;
            implicitHeight: Config.options.statusBar.height;

            Workspaces {
                anchors {
                    left: parent.left;
                    leftMargin: statusBarRoot.spacing;
                }

                screen: modelData;
            }
            Clock { anchors.centerIn: parent; }
            SystemTray {
                anchors {
                    verticalCenter: parent.verticalCenter;
                    right: settingsButton.active ? settingsButton.left : parent.right;
                    rightMargin: statusBarRoot.spacing;
                }
            }
            SettingsButton {
                id: settingsButton;

                anchors {
                    verticalCenter: parent.verticalCenter;
                    right: parent.right;
                    rightMargin: statusBarRoot.spacing;
                }
            }
        }
    }
}
