pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.Common

Singleton {
	// https://github.com/end-4/dots-hyprland/blob/main/dots/.config/quickshell/ii/modules/common/functions/FileUtils.qml#L12
	function trimFileProtocol(file: string): string {
		const protocol = "file://";

		let newFile = file;
		if (typeof newFile !== "string") {
			newFile = file.toString();
		}

		return newFile.startsWith(protocol) ? newFile.slice(protocol.length) : newFile;
	}

	function screenFor(monitor: HyprlandMonitor): ShellScreen {
		return Quickshell.screens.find(screen => screen.name === monitor?.name);
	}

	function linearizeColor(color: real): real {
		if (color <= 0.04045) {
			return color / 12.92;
		}

		return Math.pow((color + 0.055) / 1.055, 2.4);
	}

	function getRelativeLuminance(color: color): real {
		const R = linearizeColor(color.r);
		const G = linearizeColor(color.g);
		const B = linearizeColor(color.b);

		return 0.2126 * R + 0.7152 * G + 0.0722 * B;
	}

	function contrastTextColor(background: color): color {
		const Y = getRelativeLuminance(background);
		const whiteContrast = (1 + 0.05) / (Y + 0.05);
		const blackContrast = (Y + 0.05) / (0 + 0.05);

		return whiteContrast > blackContrast ? Config.colors.text.light : Config.colors.text.dark;
	}

	function returnBasedOnStatusBarPosition(top, bottom) {
		if (Config.options.statusBar.position === "top") {
			return top;
		} else if (Config.options.statusBar.position === "bottom") {
			return bottom;
		}

		return null;
	}

	function getRadius(): real {
		return Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;
	}
}
