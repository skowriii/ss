import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
	Subsection {
		Dropdown {
			title: "Position";
			values: ["top", "bottom"];

			onActivatedChanged: Config.options.statusBar.position = this.activated;

			Component.onCompleted: {
				this.currentActivated = Config.options.statusBar.position;
			}
		}

		TextInput {
			title: "Height";
			value: Config.options.statusBar.height;

			onValueChanged: Config.options.statusBar.height = this.value;
		}

		Dropdown {
			title: "Hide automatically";
			tip: "Hides StatusBar if mouse cursor is not hovering above.";
			values: ["true", "false"];

			onActivatedChanged: Config.options.statusBar.autoHide = this.activated === this.values[0];
			Component.onCompleted: {
				this.currentActivated = Config.options.statusBar.autoHide ? this.values[0] : this.values[1];
			}
		}
	}
}
