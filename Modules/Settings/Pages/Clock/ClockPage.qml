import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
	Subsection {
		Dropdown {
			title: "Enabled";
			values: ["true", "false"];

			onActivatedChanged: Config.options.clock.enabled = this.activated === this.values[0];

			Component.onCompleted: {
				this.currentActivated = Config.options.clock.enabled ? this.values[0] : this.values[1];
			}
		}

		Dropdown {
			title: "Seconds";
			values: ["show", "hide"];

			onActivatedChanged: Config.options.clock.showSeconds = this.activated === this.values[0];

			Component.onCompleted: {
				this.currentActivated = Config.options.clock.showSeconds ? this.values[0] : this.values[1];
			}
		}

		TextInput {
			title: "Custom Format";
			tip: "Supports showing both date and time, disables hover behavior.";
			value: Config.options.clock.customFormat;

			onValueChanged: Config.options.clock.customFormat = this.value;
		}
	}
}
