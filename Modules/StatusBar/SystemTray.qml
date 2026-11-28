import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick
import qs.Common

Loader {
	id: root;

	property bool menuOpen: false;

	active: Config.options.systemTray.enabled && SystemTray.items.values.length > 0;
	sourceComponent: Component {
		Rectangle {
			id: systemTrayBackground;

			anchors.centerIn: parent;

			width: systemTrayRow.width;
			height: parseInt(Config.options.statusBar.height * 0.8);
			color: Config.colors.background.normal;

			Row {
				id: systemTrayRow;

				anchors.centerIn: parent;

				height: parent.height;
				spacing: Config.options.systemTray.spacing;

				Repeater {
					model: SystemTray.items;

					IconImage {
						id: systemTrayIcon;

						anchors.verticalCenter: parent.verticalCenter;

						required property SystemTrayItem modelData;

						width: Config.options.general.font.normalSize;
						height: this.width;
						source: modelData.icon;

						QsMenuAnchor {
							id: systemTrayMenu;

							anchor.window: QsWindow.window;

							menu: systemTrayIcon.modelData.menu;

							onOpened: root.menuOpen = true;
							onClosed: root.menuOpen = false;
						}

						MouseArea {
							anchors.fill: parent;

							hoverEnabled: true;
							cursorShape: Qt.PointingHandCursor;
							acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton;

							onClicked: mouse => {
								systemTrayMenu.anchor.rect.x = QsWindow.window.width - mouse.x;
								systemTrayMenu.anchor.rect.y = QsWindow.window.height - mouse.y;

								if (mouse.button === Qt.LeftButton) {
									if (systemTrayIcon.modelData.onlyMenu) {
										systemTrayMenu.open();
									} else {
										systemTrayIcon.modelData.activate();
									}
								} else if (mouse.button === Qt.MiddleButton) {
									systemTrayIcon.modelData.secondaryActivate();
								} else if (mouse.button === Qt.RightButton) {
									if (systemTrayIcon.modelData.hasMenu) {
										systemTrayMenu.open();
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
