import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import qs.Common
import qs.Prefabs.Components

Scope {
	id: powerMenuRoot;

	readonly property list<string> commands: [ "shutdown", "reboot", "lock", "logout", "sleep" ];

	property bool open: false;

	Connections {
		target: PowerMenuSignals;

		function onPowerMenuButtonClicked() {
			powerMenuRoot.open = true;
		}
	}

	LazyLoader {
		id: powerMenuLazyLoader;

		active: powerMenuRoot.open;

		PanelWindow {
			anchors {
				top: true;
				left: true;
				bottom: true;
				right: true;
			}

			WlrLayershell.namespace: "ss:powerMenu";
			WlrLayershell.layer: WlrLayer.Overlay;

			exclusionMode: ExclusionMode.Ignore;
			color: "#aa000000";

			Rectangle {
				id: powerMenuBackground;

				anchors.centerIn: parent;

				color: Config.colors.background.normal;
				width: powerMenuButtons.width + 25;
				height: 250;
				radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

				Row {
					id: powerMenuButtons;

					anchors.centerIn: parent;

					spacing: 5;

					Repeater {
						model: {
							const powerMenuCommands = Config.options.powerMenu.commands;

							let commands = [];

							for (const cmdName in powerMenuCommands) {
								if (powerMenuRoot.commands.some(name => name === cmdName) && powerMenuCommands[cmdName] !== '') {
									commands.push({
										name: cmdName,
										command: powerMenuCommands[cmdName]
									});
								}
							}

							return commands;
						}

						SSButton {
							required property string name;
							required property string command;

							iconSource: `root:/Icons/powermenu/${this.name}.svg`;
							implicitHeight: 100;

							onClicked: {
								powerMenuRoot.open = false;
							}
						}
					}
				}
			}
		}
	}

	GlobalShortcut {
		id: powerMenuGlobalShortcut;

		name: "openPowerMenu";
		description: "Open PowerMenu.";
		appid: "ss";

		onPressed: powerMenuRoot.open = !powerMenuRoot.open;
	}
}
