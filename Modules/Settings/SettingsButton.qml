import QtQuick
import qs.Common
import qs.Prefabs.Components

Loader {
	active: Config.options.general.settingsButton;
	sourceComponent: Component {
		SSButton {
			iconSource: "root:/Icons/gear/gear.svg";
			implicitHeight: Config.options.statusBar.height;

			onClicked: mouse => SettingsSignals.settingsButtonClicked(mouse);
		}
	}
}
