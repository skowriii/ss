import Quickshell
import Quickshell.Hyprland
import QtQuick

Scope {
	id: powerMenuRoot;

	property bool open: false;

	Connections {
		target: PowerMenuSignals;

		function onPowerMenuButtonClicked() {
			powerMenuRoot.open = true;
		}
	}

	LazyLoader {
		id: powerMenuLazyLoader;

		active: powerMenuRoot.open;
	}

	GlobalShortcut {
		id: powerMenuGlobalShortcut;

		name: "openPowerMenu";
		description: "Open PowerMenu.";
		appid: "ss";

		onPressed: powerMenuRoot.open = !powerMenuRoot.open;
	}
}
