import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
	Subsection {
		Dropdown {
			title: "Enabled";
			values: ["true", "false"];

			onActivatedChanged: {
				if (this.activated === this.values[0])
					Config.options.powerMenu.enabled = true;
				else
					Config.options.powerMenu.enabled = false;
			}

			Component.onCompleted: {
				this.currentActivated = Config.options.powerMenu.enabled ? this.values[0] : this.values[1];
			}
		}
	}

	Subsection {
		title: "Button";

		Dropdown {
			title: "Enabled";
			values: ["true", "false"];

			onActivatedChanged: {
				if (this.activated === this.values[0])
					Config.options.powerMenu.button = true;
				else
					Config.options.powerMenu.button = false;
			}

			Component.onCompleted: {
				this.currentActivated = Config.options.powerMenu.button ? this.values[0] : this.values[1];
			}
		}
	}

	Subsection {
		title: "Commands";

		Subsubsection {
			title: "Shutdown";

			TextInput {
				title: "Name";
				tip: "Name of the icon file.";
				value: Config.options.powerMenu.commands.shutdown.name;

				onValueChanged: Config.options.powerMenu.commands.shutdown.name = this.value;
			}

			TextInput {
				title: "Command";
				value: Config.options.powerMenu.commands.shutdown.command;

				onValueChanged: Config.options.powerMenu.commands.shutdown.command = this.value;
			}

			Dropdown {
				title: "Ask For Confirmation";
				values: ["true", "false"];

				onActivatedChanged: {
					Config.options.powerMenu.commands.shutdown.askForConfirmation = this.activated === this.values[0];
				}

				Component.onCompleted: {
					this.currentActivated = Config.options.powerMenu.commands.shutdown.askForConfirmation
					 ? this.values[0]
					 : this.values[1];
				}
			}
		}

		Subsubsection {
			title: "Reboot";

			TextInput {
				title: "Name";
				tip: "Name of the icon file.";
				value: Config.options.powerMenu.commands.reboot.name;

				onValueChanged: Config.options.powerMenu.commands.reboot.name = this.value;
			}

			TextInput {
				title: "Command";
				value: Config.options.powerMenu.commands.reboot.command;

				onValueChanged: Config.options.powerMenu.commands.reboot.command = this.value;
			}

			Dropdown {
				title: "Ask For Confirmation";
				values: ["true", "false"];

				onActivatedChanged: {
					Config.options.powerMenu.commands.reboot.askForConfirmation = this.activated === this.values[0];
				}

				Component.onCompleted: {
					this.currentActivated = Config.options.powerMenu.commands.reboot.askForConfirmation
					 ? this.values[0]
					 : this.values[1];
				}
			}
		}

		Subsubsection {
			title: "Lock";

			TextInput {
				title: "Name";
				tip: "Name of the icon file.";
				value: Config.options.powerMenu.commands.lock.name;

				onValueChanged: Config.options.powerMenu.commands.lock.name = this.value;
			}

			TextInput {
				title: "Command";
				value: Config.options.powerMenu.commands.lock.command;

				onValueChanged: Config.options.powerMenu.commands.lock.command = this.value;
			}

			Dropdown {
				title: "Ask For Confirmation";
				values: ["true", "false"];

				onActivatedChanged: {
					Config.options.powerMenu.commands.lock.askForConfirmation = this.activated === this.values[0];
				}

				Component.onCompleted: {
					this.currentActivated = Config.options.powerMenu.commands.lock.askForConfirmation
					 ? this.values[0]
					 : this.values[1];
				}
			}
		}

		Subsubsection {
			title: "Logout";

			TextInput {
				title: "Name";
				tip: "Name of the icon file.";
				value: Config.options.powerMenu.commands.logout.name;

				onValueChanged: Config.options.powerMenu.commands.logout.name = this.value;
			}

			TextInput {
				title: "Command";
				value: Config.options.powerMenu.commands.logout.command;

				onValueChanged: Config.options.powerMenu.commands.logout.command = this.value;
			}

			Dropdown {
				title: "Ask For Confirmation";
				values: ["true", "false"];

				onActivatedChanged: {
					Config.options.powerMenu.commands.logout.askForConfirmation = this.activated === this.values[0];
				}

				Component.onCompleted: {
					this.currentActivated = Config.options.powerMenu.commands.logout.askForConfirmation
					 ? this.values[0]
					 : this.values[1];
				}
			}
		}

		Subsubsection {
			title: "Sleep";

			TextInput {
				title: "Name";
				tip: "Name of the icon file.";
				value: Config.options.powerMenu.commands.sleep.name;

				onValueChanged: Config.options.powerMenu.commands.sleep.name = this.value;
			}

			TextInput {
				title: "Command";
				value: Config.options.powerMenu.commands.sleep.command;

				onValueChanged: Config.options.powerMenu.commands.sleep.command = this.value;
			}

			Dropdown {
				title: "Ask For Confirmation";
				values: ["true", "false"];

				onActivatedChanged: {
					Config.options.powerMenu.commands.sleep.askForConfirmation = this.activated === this.values[0];
				}

				Component.onCompleted: {
					this.currentActivated = Config.options.powerMenu.commands.sleep.askForConfirmation
					 ? this.values[0]
					 : this.values[1];
				}
			}
		}
	}
}
