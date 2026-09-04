pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import QtQuick
import qs.Common.Types

/* Palette (light to dark)
 * #ba7884
 * #78b0ba
 * #343348
 * #2b2a3c
 * #242331
 * #1a1924
 * #111118
 */

Singleton {
	property alias options: configJsonAdapter;
	property alias colors: colorsJsonAdapter;

	FileView {
		id: configFileView;

		path: FilePath.shellConfig;
		watchChanges: true;

		onFileChanged: this.reload();
		onAdapterUpdated: this.writeAdapter();
		onLoadFailed: error => {
			if (error === FileViewError.FileNotFound) {
				this.writeAdapter();
			}
		}

		JsonAdapter {
			id: configJsonAdapter;

			property JsonObject general: JsonObject {
				property JsonObject font: JsonObject {
					property string family: "JetBrains Mono Nerd Font Propo";
					property int hugeSize: 32;
					property int bigSize: 24;
					property int normalSize: 16;
					property int smallSize: 12;
				}
				property int hoverDelay: 350;
				property bool settingsButton: true;
			}

			property JsonObject appearance: JsonObject {
				property JsonObject rounding: JsonObject {
					property bool enabled: true;
					property real cornerRadius: 10;
				}
				property JsonObject animations: JsonObject {
					property int duration: 150;
				}
			}

			property JsonObject statusBar: JsonObject {
				property string position: "top"; // "top" | "bottom"
				property int height: 50;
			}

			property JsonObject clock: JsonObject {
				property bool enabled: true;
				property bool showSeconds: false;
				property string customFormat: "";
			}

			property JsonObject workspaces: JsonObject {
				property bool enabled: true;
				property bool hideEmpty: false;
				property JsonObject identificators: JsonObject {
					property bool permanent: true;
					property string activationMethod: "hold"; // "hold" | "toggle"
				}
			}

			property JsonObject systemTray: JsonObject {
				property bool enabled: true;
				property real spacing: 1;
			}

			property JsonObject osd: JsonObject {
				property int hideTimeout: 1000;
				property JsonObject volume: JsonObject {
					property bool enabled: true;
					property string style: "full"; // "full" | "compact"
				}
			}

			property JsonObject powerMenu: JsonObject {
				property bool enabled: true;
				property bool button: true;
				property JsonObject commands: JsonObject {
					property Command shutdown: Command {
						name: "shutdown";
						command: "hyprshutdown -p 'systemctl poweroff'";
						askForConfirmation: true;
					}
					property Command reboot: Command {
						name: "reboot";
						command: "hyprshutdown -p 'systemctl reboot'";
						askForConfirmation: true;
					}
					property Command lock: Command {
						name: "lock";
						command: "hyprlock";
						askForConfirmation: false;
					}
					property Command logout: Command {
						name: "logout";
						command: "hyprshutdown";
						askForConfirmation: true;
					}
					property Command sleep: Command {
						name: "sleep";
						command: "systemctl suspend";
						askForConfirmation: false;
					}
				}
				// property var commands: [
				// 	{
				// 		name: "shutdown",
				// 		command: "hyprshutdown -p 'systemctl poweroff'",
				// 		askForConfirmation: true
				// 	},
				// 	{
				// 		name: "reboot",
				// 		command: "hyprshutdown -p 'systemctl reboot'",
				// 		askForConfirmation: true
				// 	},
				// 	{
				// 		name: "lock",
				// 		command: "hyprlock",
				// 		askForConfirmation: false
				// 	},
				// 	{
				// 		name: "logout",
				// 		command: "hyprshutdown",
				// 		askForConfirmation: true
				// 	},
				// 	{
				// 		name: "sleep",
				// 		command: "systemctl suspend",
				// 		askForConfirmation: false
				// 	}
				// ];
			}
		}
	}

	FileView {
		id: colorsFileView;

		path: FilePath.shellColorsConfig;
		watchChanges: true;

		onFileChanged: this.writeAdapter();
		onAdapterUpdated: this.writeAdapter();
		onLoadFailed: error => {
			if (error === FileViewError.FileNotFound) {
				this.writeAdapter();
			}
		}

		JsonAdapter {
			id: colorsJsonAdapter;

			property JsonObject general: JsonObject {
				property color foreground: "#78b0ba";
				property color inactive: "#2b2a3c";
				property color hovered: "#242331";
			}

			property JsonObject text: JsonObject {
				property color light: "#e4eff1";
				property color dark: "#1c2d30";
			}

			property JsonObject background: JsonObject {
				property color normal: "#111118";
				property color light: "#343348";
				property color dark: "#1a1924"
			}

			property JsonObject border: JsonObject {
				property color active: "#4e4c6b";
			}

			property JsonObject button: JsonObject {
				property color background: "#2b2a3c";
			}

			property JsonObject dropdown: JsonObject {
				property color background: "#1a1924";
			}

			property JsonObject workspaces: JsonObject {
				property color urgent: "#ba7884";
			}

			property JsonObject horizontalRule: JsonObject {
				property color background: "#242331";
			}
		}
	}
}
