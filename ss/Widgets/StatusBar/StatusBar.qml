import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import Quickshell.Services.SystemTray
import Quickshell.Services.UPower
import QtQuick
import qs
import qs.Common
import qs.Widgets.SystemTray
import qs.Widgets.SystemMenu
import qs.Widgets.BatteryIndicator

Variants {
    model: Quickshell.screens;

    PanelWindow {
        required property ShellScreen modelData;

        anchors {
            top: Utilities.checkStatusBarAtTop();
            bottom: Utilities.checkStatusBarAtBottom();
            left: true;
            right: true;
        }

        screen: this.modelData;
        implicitHeight: Config.statusBarHeight;
        color: Config.colors.background;
        mask: Region {
            intersection: systemTrayButton.systemTray.open ? Intersection.Combine : Intersection.Xor;
            x: systemTrayButton.systemTray.open ? systemTrayButton.x : 0;
            y: systemTrayButton.systemTray.open ? systemTrayButton.y : 0;
            width: systemTrayButton.systemTray.open ? systemTrayButton.width : 0;
            height: systemTrayButton.systemTray.open ? systemTrayButton.width : 0;

            Region { item: systemTrayButton.systemTray; }
        }

        PanelWindow {
            id: statusBarOverlay;

            implicitWidth: Hyprland.focusedMonitor?.width;
            implicitHeight: Hyprland.focusedMonitor?.height + Config.statusBarHeight;
            WlrLayershell.layer: WlrLayer.Overlay;
            color: "transparent";
            visible: systemTrayButton.systemTray.open;
            mask: Region {
                intersection: Intersection.Xor;
                item: systemTrayButton;

                Region { item: systemTrayButton.systemTray; }
            }

            MouseArea {
                anchors.fill: parent;

                onClicked: {
                    systemTrayButton.systemTray.toggle();
                }
            }
        }

        Workspaces {
            visible: Config.enableWorkspaces;
        }
        WindowTitle {
            visible: Config.enableWindowTitle;
        }
        Clock {
            anchors {
                right: {
                    if (batteryIndicator.visible)
                        return batteryIndicator.left;
                    else if (systemTrayButton.visible)
                        return systemTrayButton.left;
                    else
                        return systemMenuButton.left;
                }
                rightMargin: {
                    if (batteryIndicator.visible)
                        return Config.rowSpacing;
                    else
                        return 10;
                }
            }

            visible: Config.enableClock;
        }
        BatteryIndicator {
            id: batteryIndicator;

            anchors {
                verticalCenter: parent.verticalCenter;
                right: systemTrayButton.visible ? systemTrayButton.left : systemMenuButton.left;
                rightMargin: 10;
            }

            visible: Config.enableBatteryIndicator && UPower.displayDevice.isLaptopBattery;
        }
        SystemMenuButton {
            id: systemMenuButton;

            anchors.verticalCenter: parent.verticalCenter;

            x: parent.width - this.width - Config.statusBarSpaceFromEdge;
        }
        Rectangle {
            id: systemTrayFocused;

            anchors.fill: parent;

            color: systemTrayButton.systemTray.open ? "#aa000000" : "#00000000";

            Behavior on color {
                ColorAnimation { duration: Config.animationDuration; }
            }
        }
        SystemTrayButton {
            id: systemTrayButton;

            anchors {
                verticalCenter: parent.verticalCenter;
                right: systemMenuButton.left;
                rightMargin: Config.rowSpacing;
            }

            visible: Config.enableSystemTray;
        }
    }
}
