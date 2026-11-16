import Quickshell
import Quickshell.Io
import QtQuick
import qs.Common

Item {
	id: root;

	required property list<string> command;

	property bool running: true;
	property string text: '';

	width: processText.width;
	height: processText.height;

	Text {
		id: processText;

		font {
			family: Config.options.general.font.family;
			pixelSize: Config.options.general.font.bigSize;
		}

		color: Utilities.contrastTextColor(Config.colors.background.normal);
	}

	Process {
		id: process;

		running: root.running;
		command: root.command;
		stdout: StdioCollector {
			onStreamFinished: {
				if (root.text === '') {
					processText.text = this.text;

					return;
				}

				if (root.text.includes("{command}")) {
					processText.text = root.text.replace("{command}", this.text);
				} else if (!root.text.includes("{command}")) {
					processText.text = "text provided does not contain '{command}'!";
				} else {
					processText.text = this.text;
				}
			}
		}
	}
}
