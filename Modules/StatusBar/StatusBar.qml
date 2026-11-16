import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Common
import qs.Modules.Settings
import qs.Modules.PowerMenu

Scope {
	LazyLoader {
		id: statusBarLazyLoader;

		readonly property int spacing: Config.options.statusBar.height * 0.2;

		active: !Hyprland.focusedWorkspace?.activeToplevel?.wayland?.fullscreen;

		Variants {
			model: Quickshell.screens;

			PanelWindow {
				default property ShellScreen modelData;

				anchors {
					top: Utilities.returnBasedOnStatusBarPosition(true, false);
					left: true;
					bottom: Utilities.returnBasedOnStatusBarPosition(false, true);
					right: true;
				}

				WlrLayershell.namespace: "ss:statusBar";
				WlrLayershell.layer: {
					if (peekStatusBarShortcut.show) {
						return WlrLayer.Overlay;
					} else {
						return WlrLayer.Top;
					}
				}

				color: Config.colors.background.normal;
				screen: modelData;
				implicitHeight: Config.options.statusBar.height;

				Workspaces {
					anchors {
						left: parent.left;
						leftMargin: statusBarLazyLoader.spacing;
					}

					screen: modelData;
				}
				WindowTitle { anchors.centerIn: parent; }
				Clock {
					anchors {
						right: {
							if (Config.options.windowTitle.enabled) {
								return systemTray.left;
							}
						}
						centerIn: {
							if (!Config.options.windowTitle.enabled) {
								return parent;
							}
						}
						verticalCenter: parent.verticalCenter;
						rightMargin: {
							if (Config.options.windowTitle.enabled) {
								return statusBarLazyLoader.spacing;
							}

							return 0;
						}
					}
				}
				SystemTray {
					id: systemTray;

					anchors {
						verticalCenter: parent.verticalCenter;
						right: {
							if (battery.active) {
								return battery.left;
							} else if (settingsButton.active) {
								return settingsButton.left
							} else if (powerMenuButton.active) {
								return powerMenuButton.left;
							} else {
								return parent.right;
							}
						}
						rightMargin: statusBarLazyLoader.spacing;
					}
				}
				Battery {
					id: battery;

					anchors {
						verticalCenter: parent.verticalCenter;
						right: {
							if (settingsButton.active) {
								return settingsButton.left;
							} else if (powerMenuButton.active) {
								return powerMenuButton.left;
							} else {
								return parent.right;
							}
						}
						rightMargin: statusBarLazyLoader.spacing;
					}
				}
				SettingsButton {
					id: settingsButton;

					anchors {
						verticalCenter: parent.verticalCenter;
						right: powerMenuButton.active ? powerMenuButton.left : parent.right;
						rightMargin: statusBarLazyLoader.spacing;
					}
				}
				PowerMenuButton {
					id: powerMenuButton;

					anchors {
						verticalCenter: parent.verticalCenter;
						right: parent.right;
						rightMargin: statusBarLazyLoader.spacing;
					}
				}
			}
		}
	}

	GlobalShortcut {
		id: peekStatusBarShortcut;

		property bool show: false;

		name: "peekStatusBar";
		description: "Force StatusBar to show.";
		appid: "ss";

		onPressed: {
			this.show = true;
			statusBarLazyLoader.active = true;
		}

		onReleased: {
			this.show = false;
			statusBarLazyLoader.active = !Hyprland.focusedWorkspace?.activeToplevel?.wayland?.fullscreen;
		}
	}
}
