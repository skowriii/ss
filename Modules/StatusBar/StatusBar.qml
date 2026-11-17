import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Common
import qs.Modules.Settings
import qs.Modules.PowerMenu

Scope {
	id: root;

	readonly property int spacing: Config.options.statusBar.height * 0.2;

	Variants {
		model: Quickshell.screens;

		PanelWindow {
			id: statusBar;

			default property ShellScreen modelData;

			anchors {
				top: Utilities.returnBasedOnStatusBarPosition(true, false);
				left: true;
				bottom: Utilities.returnBasedOnStatusBarPosition(false, true);
				right: true;
			}

			WlrLayershell.namespace: "ss:statusBar";
			WlrLayershell.layer: WlrLayer.Overlay;

			visible: {
				if (Hyprland.focusedWorkspace?.toplevels.values.length === 0) {
					return true;
				} else {
					return !Hyprland.activeToplevel?.wayland?.fullscreen || peekStatusBarShortcut.show;
				}
			}
			color: Config.colors.background.normal;
			screen: modelData;
			implicitHeight: Config.options.statusBar.height;

			Workspaces {
				anchors {
					left: parent.left;
					leftMargin: root.spacing;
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
							return root.spacing;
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
					rightMargin: root.spacing;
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
					rightMargin: root.spacing;
				}
			}
			SettingsButton {
				id: settingsButton;

				anchors {
					verticalCenter: parent.verticalCenter;
					right: powerMenuButton.active ? powerMenuButton.left : parent.right;
					rightMargin: root.spacing;
				}
			}
			PowerMenuButton {
				id: powerMenuButton;

				anchors {
					verticalCenter: parent.verticalCenter;
					right: parent.right;
					rightMargin: root.spacing;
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
		}
		onReleased: {
			this.show = false;
		}
	}
}
