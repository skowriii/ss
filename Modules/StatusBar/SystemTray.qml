import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick
import qs.Common

Loader {
    active: Config.options.systemTray.enabled && SystemTray.items.values.length > 0;
    sourceComponent: Component {
        ClippingRectangle {
            id: systemTrayBackground;

            anchors.centerIn: parent;

            width: systemTrayRow.width;
            height: parseInt(Config.options.statusBar.height * 0.8);
            color: Config.colors.general.inactive;
            radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

            Behavior on color {
                ColorAnimation { duration: Config.options.appearance.animations.duration; }
            }

            Behavior on width {
                NumberAnimation { duration: Config.options.appearance.animations.duration; }
            }

            Row {
                id: systemTrayRow;

                anchors.centerIn: parent;

                height: parent.height;
                spacing: Config.options.systemTray.spacing;
                padding: 5;

                Repeater {
                    model: SystemTray.items;

                    IconImage {
                        id: systemTrayIcon;

                        anchors.verticalCenter: parent.verticalCenter;

                        required property SystemTrayItem modelData;

                        width: parseInt(Config.options.statusBar.height * 0.65);
                        height: this.width;
                        source: modelData.icon;

                        QsMenuAnchor {
                            id: systemTrayMenu;

                            anchor.window: QsWindow.window;

                            menu: systemTrayIcon.modelData.menu;
                        }

                        MouseArea {
                            anchors.fill: parent;

                            hoverEnabled: true;
                            cursorShape: Qt.PointingHandCursor;
                            acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton;

                            onClicked: mouse => {
                                systemTrayMenu.anchor.rect.x = QsWindow.window.width - mouse.x;
                                systemTrayMenu.anchor.rect.y = mouse.y;

                                if (mouse.button === Qt.LeftButton) {
                                    if (systemTrayIcon.modelData.onlyMenu)
                                        systemTrayMenu.open();
                                    else
                                        systemTrayIcon.modelData.activate();
                                }
                                else if (mouse.button === Qt.MiddleButton)
                                    systemTrayIcon.modelData.secondaryActivate();
                                else if (mouse.button === Qt.RightButton) {
                                    if (systemTrayIcon.modelData.hasMenu)
                                        systemTrayMenu.open();
                                }
                            }
                        }
                    }
                }
            }

            MouseArea {
                anchors.fill: parent;

                hoverEnabled: true;
                cursorShape: Qt.PointingHandCursor;
                propagateComposedEvents: true;

                onEntered: systemTrayBackground.color = Config.colors.general.hovered;
                onExited: systemTrayBackground.color = Config.colors.general.inactive;
            }
        }
    }
}
