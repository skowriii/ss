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
}
