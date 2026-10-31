import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
	Subsection {
		Dropdown {
			title: "Enabled";
			values: ["true", "false"];

			onActivatedChanged: Config.options.windowTitle.enabled = this.activated === this.values[0];

			Component.onCompleted: {
				this.currentActivated = Config.options.windowTitle.enabled ? this.values[0] : this.values[1];
			}
		}

		TextInput {
			title: "Width";
			tip: "Width of text before it's elided.";
			value: Config.options.windowTitle.width;

			onValueChanged: Config.options.windowTitle.width = this.value;
		}
	}
}
