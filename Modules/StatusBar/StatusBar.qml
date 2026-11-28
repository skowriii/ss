import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import qs.Common
import qs.Modules.Settings
import qs.Modules.PowerMenu

Scope {
	id: statusBar;

	readonly property int spacing: Config.options.statusBar.height * 0.2;

	Connections {
		target: Hyprland;

		function onActiveToplevelChanged() {
			Hyprland.refreshToplevels();
		}

		function onRawEvent(event: HyprlandEvent) {
			if (event.name === "changefloatingmode" || event.name === "fullscreen") {
				Hyprland.refreshToplevels();
			}
		}
	}

	Variants {
		model: Quickshell.screens;

		PanelWindow {
			id: panelWindow;

			default property ShellScreen modelData;

			function updateMargins() {
				const workspaceIsEmpty = (Hyprland.focusedWorkspace?.toplevels.values.length ?? 0) === 0;

				if (Config.options.statusBar.autoHide) {
					if (!workspaceIsEmpty && Hyprland.activeToplevel?.wayland?.fullscreen) {
						return peekStatusBarShortcut.show ? 0 : -Config.options.statusBar.height;
					}

					if (systemTray.menuOpen) {
						return 0;
					}

					return hoverHandler.hovered ? 0 : -Config.options.statusBar.height;
				}
				else {
					if (peekStatusBarShortcut.show || workspaceIsEmpty) {
						return 0;
					}

					if (Hyprland.activeToplevel?.lastIpcObject?.floating) {
						return !Hyprland.focusedWorkspace?.hasFullscreen ? 0 : -Config.options.statusBar.height;
					}

					return !Hyprland.activeToplevel?.wayland?.fullscreen ? 0 : -Config.options.statusBar.height;
				}
			}

			anchors {
				top: Utilities.returnBasedOnStatusBarPosition(true, false);
				left: true;
				bottom: Utilities.returnBasedOnStatusBarPosition(false, true);
				right: true;
			}
			margins {
				top: Utilities.returnBasedOnStatusBarPosition(this.updateMargins(), 0);
				bottom: Utilities.returnBasedOnStatusBarPosition(0, this.updateMargins());
			}

			WlrLayershell.namespace: "ss:statusBar";
			WlrLayershell.layer: WlrLayer.Overlay;

			color: Config.colors.background.normal;
			screen: modelData;
			implicitHeight: Config.options.statusBar.height + 1;

			HoverHandler { id: hoverHandler; }

			Workspaces {
				anchors {
					left: parent.left;
					leftMargin: statusBar.spacing;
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
							return statusBar.spacing;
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
					rightMargin: statusBar.spacing;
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
					rightMargin: statusBar.spacing;
				}
			}
			SettingsButton {
				id: settingsButton;

				anchors {
					verticalCenter: parent.verticalCenter;
					right: powerMenuButton.active ? powerMenuButton.left : parent.right;
					rightMargin: statusBar.spacing;
				}
			}
			PowerMenuButton {
				id: powerMenuButton;

				anchors {
					verticalCenter: parent.verticalCenter;
					right: parent.right;
					rightMargin: statusBar.spacing;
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

		onPressed: this.show = true;
		onReleased: this.show = false;
	}
}
