import Quickshell
import Quickshell.Widgets
import QtQuick
import qs.Common
import qs.Prefabs.Animations

Loader {
	id: clockRoot;

	property var defaultLocale: Qt.locale();

	active: Config.options.clock.enabled;
	sourceComponent: Component {
		Rectangle {
			id: clockBackground;

			anchors.centerIn: parent;

			width: timeText.width;
			height: Config.options.statusBar.height * 0.8;
			radius: Utilities.getRadius();
			color: Config.colors.background.normal;

			Behavior on color {
				ColorAnimation { duration: Config.options.appearance.animations.duration; }
			}

			Behavior on width {
				NumberAnimation { duration: Config.options.appearance.animations.duration; }
			}

			SwitchAnimation {
				id: switchText;
				script: {
					clockBackground.width = this.toTarget.width;
				}
			}

			SystemClock {
				id: clock;

				precision: {
					if (Config.options.clock.showSeconds || Config.options.clock.customFormat !== "") {
						return SystemClock.Seconds;
					}

					return SystemClock.Minutes;
				}
			}

			Text {
				id: timeText;

				anchors.centerIn: parent;

				font {
					family: Config.options.general.font.family;
					pixelSize: Config.options.general.font.normalSize;
				}

				text: {
					if (Config.options.clock.customFormat !== "") {
						return Qt.formatDateTime(clock.date, Config.options.clock.customFormat);
					} else if (Config.options.clock.showSeconds) {
						return Qt.formatTime(clock.date, "hh:mm:ss");
					} else {
						return Qt.formatTime(clock.date, clockRoot.defaultLocale);
					}
				}
				color: Utilities.contrastTextColor(clockBackground.color);
				padding: 10;

				onWidthChanged: clockBackground.width = this.width;
			}

			Text {
				id: dateText;

				anchors.centerIn: parent;

				font {
					family: Config.options.general.font.family;
					pixelSize: Config.options.general.font.normalSize;
				}

				text: Qt.formatDate(clock.date, clockRoot.defaultLocale);
				color: Utilities.contrastTextColor(clockBackground.color);
				padding: 10;
				opacity: 0;
				visible: false;
			}

			Timer {
				id: switchTimer;

				interval: Config.options.general.hoverDelay;

				onTriggered: {
					switchText.stop();
					switchText.fromTarget = timeText;
					switchText.toTarget = dateText;
					switchText.start();
				}
			}

			MouseArea {
				id: clockMouseArea;

				anchors.fill: parent;

				visible: Config.options.clock.customFormat === "";
				hoverEnabled: true;

				onEntered: {
					clockBackground.color = Config.colors.general.hovered;

					switchTimer.start();
				}
				onExited: {
					clockBackground.color = Config.colors.background.normal;

					switchTimer.stop();

					switchText.stop();
					switchText.fromTarget = dateText;
					switchText.toTarget = timeText;
					switchText.start();
				}
			}
		}
	}
}
