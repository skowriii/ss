import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import qs.Common
import qs.Common.Types
import qs.Prefabs.Components
import qs.Modules.PowerMenu

Scope {
	id: powerMenuRoot;

	readonly property list<Command> model: {
		const commands = ["shutdown", "reboot", "lock", "logout", "sleep"];
		const powerMenuCommands = Config.options.powerMenu.commands;

		let model = [];

		commands.forEach(commandName => {
			if (powerMenuCommands[commandName] !== null
			 && powerMenuCommands[commandName] !== undefined
			 && powerMenuCommands[commandName].command.length > 0) {
				model.push(powerMenuCommands[commandName]);
			}
		});

		if (model.length <= 0) {
			PowerMenuSignals.commandsChanged(0);

			return [];
		}

		PowerMenuSignals.commandsChanged(model.length);

		return model;
	}
	readonly property int iconSize: 48;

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

		active: Config.options.powerMenu.enabled && powerMenuRoot.model.length > 0 && powerMenuRoot.open;

		PanelWindow {
			id: powerMenuWindow;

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

			Item {
				anchors.fill: parent;
				focus: true;

				Keys.onPressed: event => {
					if (event.key === Qt.Key_Escape) {
						powerMenuRoot.open = false;
					}
				}
			}

			ShortcutInhibitor {
				enabled: true;
				window: powerMenuWindow;
			}

			PowerMenuButton {
				x: powerMenuLazyLoader.buttonX;
				y: powerMenuLazyLoader.buttonY;
				visible: powerMenuLazyLoader.buttonVisible;
			}

			Rectangle {
				id: powerMenuBackground;

				readonly property int rowSpacing: 5;
				readonly property int buttonSize: 100;
				readonly property int itemMargin: 25;

				function runCommand(command: string) {
					Quickshell.execDetached(["sh", "-c", command]);

					powerMenuRoot.open = false;
				}

				function hideConfirmationPrompt() {
					swapAnimation.from = confirmationPrompt;
					swapAnimation.to = selectionMenu;
					swapAnimation.start();
				}

				anchors.centerIn: parent;

				color: Config.colors.background.normal;
				width: powerMenuButtons.width + 50;
				height: 250;
				radius: Utilities.getRadius();

				SequentialAnimation {
					id: swapAnimation;

					property Item from;
					property Item to;

					NumberAnimation {
						target: swapAnimation.from;
						property: "opacity";
						from: 1;
						to: 0;
						duration: Config.options.appearance.animations.duration;
					}

					PauseAnimation { duration: 50; }

					NumberAnimation {
						target: swapAnimation.to;
						property: "opacity";
						from: 0;
						to: 1;
						duration: Config.options.appearance.animations.duration;
					}
				}

				Item {
					id: selectionMenu;

					anchors.fill: parent;

					visible: this.opacity > 0;

					SSProcessText {
						anchors {
							horizontalCenter: parent.horizontalCenter;
							bottom: powerMenuButtons.top;
							bottomMargin: powerMenuBackground.itemMargin;
						}

						command: [ "whoami" ];
						text: "Goodbye, {command}";
					}

					Row {
						id: powerMenuButtons;

						anchors.centerIn: parent;

						spacing: powerMenuBackground.rowSpacing;

						Repeater {
							model: powerMenuRoot.model;

							SSButton {
								required property string name;
								required property string command;
								required property bool askForConfirmation;

								iconSource: `root:/Icons/powermenu/${this.name}.svg`;
								iconSize: powerMenuRoot.iconSize;
								implicitHeight: powerMenuBackground.buttonSize;

								onClicked: {
									if (askForConfirmation) {
										confirmationPrompt.commandChosen(this.command);

										swapAnimation.from = selectionMenu;
										swapAnimation.to = confirmationPrompt;
										swapAnimation.start();
									} else {
										powerMenuBackground.runCommand(this.command);
									}
								}
							}
						}
					}

					SSProcessText {
						anchors {
							horizontalCenter: parent.horizontalCenter;
							top: powerMenuButtons.bottom;
							topMargin: powerMenuBackground.itemMargin;
						}

						command: [Quickshell.shellPath("Scripts/pretty-uptime.sh")];
					}
				}

				Item {
					id: confirmationPrompt;

					property string command;

					signal commandChosen(command: string);

					anchors.fill: parent;

					visible: this.opacity > 0;
					opacity: 0;

					onCommandChosen: command => {
						this.command = command;
					};

					Text {
						anchors {
							horizontalCenter: parent.horizontalCenter;
							bottom: confirmationRow.top;
							bottomMargin: powerMenuBackground.itemMargin;
						}

						font {
							family: Config.options.general.font.family;
							pixelSize: Config.options.general.font.bigSize;
						}
						color: Utilities.contrastTextColor(powerMenuBackground.color);
						text: "Are you sure?";
					}

					Row {
						id: confirmationRow;

						anchors.centerIn: parent;

						spacing: powerMenuBackground.rowSpacing;

						SSButton {
							iconSource: "root:/Icons/decision/accept.svg";
							iconSize: powerMenuRoot.iconSize;
							implicitHeight: powerMenuBackground.buttonSize;

							onClicked: {
								powerMenuBackground.hideConfirmationPrompt();
								powerMenuBackground.runCommand(confirmationPrompt.command);
							}
						}

						SSButton {
							iconSource: "root:/Icons/decision/cancel.svg";
							iconSize: powerMenuRoot.iconSize;
							implicitHeight: powerMenuBackground.buttonSize;

							onClicked: powerMenuBackground.hideConfirmationPrompt();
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

		onPressed: {
			if (Config.options.powerMenu.enabled && powerMenuRoot.model.length > 0) {
				powerMenuRoot.open = !powerMenuRoot.open;

				powerMenuLazyLoader.buttonX = -100;
				powerMenuLazyLoader.buttonY = -100;
				powerMenuLazyLoader.buttonVisible = false;
			}
		}
	}
}
