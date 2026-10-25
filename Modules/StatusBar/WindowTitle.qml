import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import qs.Common

Loader {
	id: root;

	active: Config.options.windowTitle.enabled && Hyprland.focusedWorkspace?.toplevels.values.length !== 0;
	sourceComponent: Text {
		font {
			family: Config.options.general.font.family;
			pixelSize: Config.options.general.font.normalSize;
		}

		width: Config.options.windowTitle.width;
		text: Hyprland.activeToplevel?.title;
		elide: Text.ElideRight;
		color: Config.colors.text.light;
		horizontalAlignment: Text.HAlignment.AlignHCenter;
	}
}
