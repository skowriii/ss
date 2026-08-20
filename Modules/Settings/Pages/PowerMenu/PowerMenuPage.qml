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
}
