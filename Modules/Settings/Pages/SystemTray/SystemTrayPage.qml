import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
	Subsection {
		Dropdown {
			title: "Enabled";
			values: ["true", "false"];

			onActivatedChanged: Config.options.systemTray.enabled = this.activated === this.values[0];

			Component.onCompleted: {
				this.currentActivated = Config.options.systemTray.enabled ? this.values[0] : this.values[1];
			}
		}

		TextInput {
			title: "Spacing";
			value: Config.options.systemTray.spacing;

			onValueChanged: Config.options.systemTray.spacing = this.value;
		}
	}
}
