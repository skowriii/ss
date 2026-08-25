import QtQuick
import qs.Common
import qs.Prefabs.Components

Loader {
	active: Config.options.powerMenu.button;
	sourceComponent: Component {
		SSButton {
			iconSource: "root:/Icons/powermenu/shutdown.svg";
			implicitHeight: Config.options.statusBar.height;

			onClicked: mouse => PowerMenuSignals.powerMenuButtonClicked(mouse);
		}
	}

	Connections {
		target: PowerMenuSignals;

		function onCommandsChanged(numberOfCommands: int) {
			if (numberOfCommands <= 0) {
				root.active = false;
			} else {
				root.active = true;
			}
		}
	}
}
