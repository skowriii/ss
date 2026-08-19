import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Common
import qs.Modules.Settings

Scope {
	LazyLoader {
		id: statusBarLazyLoader;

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
				WlrLayershell.layer: {
					if (statusBarGlobalShortcut.show) {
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
				Clock { anchors.centerIn: parent; }
				SystemTray {
					anchors {
						verticalCenter: parent.verticalCenter;
						right: settingsButton.active ? settingsButton.left : parent.right;
						rightMargin: statusBarLazyLoader.spacing;
					}
				}
				SettingsButton {
					id: settingsButton;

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
		id: statusBarGlobalShortcut;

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
