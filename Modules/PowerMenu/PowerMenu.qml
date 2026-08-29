import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import qs.Common
import qs.Prefabs.Components

Scope {
	id: powerMenuRoot;

	readonly property var model: {
		const powerMenuCommands = Config.options.powerMenu.commands;

		let model = [];

		powerMenuCommands.forEach(({ name, command, askForConfirmation }) => {
			if (command !== null && command !== undefined && command.length > 0) {
				model.push({ name, command, askForConfirmation });
			}
		});

		if (model.length <= 0) {
			PowerMenuSignals.commandsChanged(0);

			return [];
		}

		PowerMenuSignals.commandsChanged(model.length);

		return model;
	}

	property bool open: false;

	Connections {
		target: PowerMenuSignals;

		function onButtonClicked() {
			powerMenuRoot.open = !powerMenuRoot.open;
			powerMenuLazyLoader.buttonVisible = !powerMenuLazyLoader.buttonVisible;
		}

		function onTransmitPosition(x: real, y: real) {
			powerMenuLazyLoader.buttonX = x;
			powerMenuLazyLoader.buttonY = y;
		}
	}

	LazyLoader {
		id: powerMenuLazyLoader;

		property real buttonX: -100;
		property real buttonY: -100;
		property bool buttonVisible: false;

		active: powerMenuRoot.model.length > 0 && powerMenuRoot.open;

		PanelWindow {
			anchors {
				top: true;
				left: true;
				bottom: true;
				right: true;
			}

			WlrLayershell.namespace: "ss:powerMenu";
			WlrLayershell.layer: WlrLayer.Overlay;
			WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive;

			exclusionMode: ExclusionMode.Ignore;
			color: "#aa000000";

			PowerMenuButton {
				x: powerMenuLazyLoader.buttonX;
				y: powerMenuLazyLoader.buttonY;
				visible: powerMenuLazyLoader.buttonVisible;
			}
			Rectangle {
				id: powerMenuBackground;

				anchors.centerIn: parent;

				color: Config.colors.background.normal;
				width: powerMenuButtons.width + 50;
				height: 250;
				radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

				SSProcessText {
					anchors {
						horizontalCenter: parent.horizontalCenter;
						bottom: powerMenuButtons.top;
						bottomMargin: 25;
					}

					command: [ "whoami" ];
					text: "Goodbye, {command}";
				}

				Row {
					id: powerMenuButtons;

					anchors.centerIn: parent;

					spacing: 5;

					Repeater {
						model: powerMenuRoot.model;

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

				SSProcessText {
					anchors {
						horizontalCenter: parent.horizontalCenter;
						top: powerMenuButtons.bottom;
						topMargin: 25;
					}

					command: ["sh", "-c", "Scripts/pretty-uptime"];
				}
			}
		}
	}

	GlobalShortcut {
		id: powerMenuGlobalShortcut;

		name: "openPowerMenu";
		description: "Open PowerMenu.";
		appid: "ss";

		onPressed: {
			if (powerMenuRoot.model.length > 0) {
				powerMenuRoot.open = !powerMenuRoot.open;
			}
		}
	}
}
