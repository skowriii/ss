import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
	Subsection {
		Dropdown {
			title: "Enabled";
			values: ["true", "false"];

			onActivatedChanged: Config.options.workspaces.enabled = this.activated === this.values[0];

			Component.onCompleted: {
				this.currentActivated = Config.options.workspaces.enabled ? this.values[0] : this.values[1];
			}
		}

		Dropdown {
			title: "Empty";
			tip: "Controls if indicators of workspaces with no active windows should be hidden."
			values: ["hide", "show"];

			onActivatedChanged: Config.options.workspaces.hideEmpty = this.activated === this.values[0];

			Component.onCompleted: {
				this.currentActivated = Config.options.workspaces.hideEmpty ? this.values[0] : this.values[1];
			}
		}
	}

	Subsection {
		title: "Identificators";

		Dropdown {
			title: "Permanent";
			tip: `Controls whether IDs should be shown at all times. Disables "Activation Method" option`;
			values: ["enable", "disable"];

			onActivatedChanged: Config.options.workspaces.identificators.permanent = this.activated === this.values[0];

			Component.onCompleted: {
				this.currentActivated = Config.options.workspaces.identificators.permanent ? this.values[0] : this.values[1];
			}
		}

		Dropdown {
			title: "Activation Method";
			tip: `What way should IDs be shown. Requires "Permanent" option to be disabled.`
			values: ["hold", "toggle"];

			onActivatedChanged: {
				Config.options.workspaces.identificators.activationMethod = this.activated === this.values[0]
					? "hold"
					: "toggle";
			}

			Component.onCompleted: {
				this.currentActivated = Config.options.workspaces.identificators.activationMethod === "hold"
					? this.values[0]
					: this.values[1];
			}
		}
	}
}
