import Quickshell.Services.UPower
import QtQuick
import QtQuick.VectorImage
import QtQuick.Effects
import qs.Common
import qs.Prefabs.Behaviors
import qs.Prefabs.Animations

Loader {
	id: root;

	readonly property real spacing: 5;
	readonly property real percentage: parseInt(UPower.displayDevice.percentage * 100);
	readonly property bool isCharging: UPower.displayDevice.state === UPowerDeviceState.Charging;
	readonly property string full: `Time to full: ${root.humanizeTime(UPower.displayDevice.timeToFull)}`;
	readonly property string empty: `Time to empty: ${root.humanizeTime(UPower.displayDevice.timeToEmpty)}`;

	function humanizeTime(time: real): string {
		const days = Math.floor(time / (24 * 3600));
		const hours = Math.floor(time % 86400 / 3600);
		const minutes = Math.floor(time % 3600 / 60); 
		const seconds = Math.floor(time % 60);

		let text = '';
		if (days > 0) {
			text += `${days}d `;
		}
		if (hours > 0) {
			text += `${hours}h `;
		}
		if (minutes > 0) {
			text += `${minutes}m `;
		}
		text += `${seconds}s`;

		return text;
	}

	active: Config.options.battery.enabled && UPower.displayDevice.ready && UPower.displayDevice.isLaptopBattery;
	sourceComponent: Component {
		Rectangle {
			id: rootRectangle;

			anchors.centerIn: parent;

			width: {
				let metricsWidth = 0;

				if (percentageText.visible) {
					metricsWidth = percentageTextMetrics.width;
				} else if (timeTo.visible) {
					metricsWidth = timeToMetrics.width;
				}

				return indicator.width + metricsWidth + root.spacing * 3;
			}
			height: Config.options.statusBar.height * 0.8;
			radius: Utilities.getRadius();
			color: Config.colors.background.normal;

			Behavior on color {
				ColorAnimation { duration: Config.options.appearance.animations.duration; }
			}

			Behavior on width {
				NumberAnimation { duration: Config.options.appearance.animations.duration; }
			}

			SwitchAnimation { id: switchText; }

			Rectangle {
				id: indicator;

				anchors {
					verticalCenter: parent.verticalCenter;
					right: {
						if (timeTo.visible) {
							return timeTo.left;
						}

						return percentageText.left;
					}
					rightMargin: root.spacing;
					alignWhenCentered: false;
				}

				width: Config.options.general.font.normalSize * 0.6;
				height: Config.options.general.font.normalSize - top.height;
				radius: Config.options.appearance.rounding.enabled ? 2 : 0;
				color: Utilities.contrastTextColor(parent.color);

				Rectangle {
					id: top;

					anchors {
						horizontalCenter: parent.horizontalCenter;
						bottom: parent.top;
						alignWhenCentered: false;
					}

					width: parent.width / 1.5;
					height: 2;
					color: parent.color;
					topLeftRadius: Config.options.appearance.rounding.enabled ? 2 : 0;
					topRightRadius: Config.options.appearance.rounding.enabled ? 2 : 0;
				}

				Rectangle {
					id: meterBackground;

					anchors {
						centerIn: parent;
						alignWhenCentered: false;
					}

					visible: false;
					width: Math.floor(indicator.width * 0.75);
					height: Math.floor(indicator.height * 0.75);
					color: rootRectangle.color;

					Rectangle {
						id: meter;

						anchors {
							horizontalCenter: parent.horizontalCenter;
							bottom: parent.bottom;
							alignWhenCentered: false;
						}

						width: parent.width;
						height: parent.height * (root.percentage / 100);
						color: {
							if (UPower.displayDevice.state === UPowerDeviceState.Charging) {
								return "#00aa00";
							} else if (root.percentage <= 20) {
								return "#aa0000";
							}

							return indicator.color;
						}

						Behavior on color {
							ColorAnimation { duration: Config.options.appearance.animations.duration; }
						}

						Behavior on height {
							NumberAnimation { duration: Config.options.appearance.animations.duration; }
						}
					}
				}

				MultiEffect {
					anchors.fill: meterBackground;

					source: meterBackground;
					maskEnabled: true;
					maskSource: ShaderEffectSource {
						sourceItem: meterBackground;
						hideSource: true;
						live: false;
						samples: 0;
					}
				}

				VectorImage {
					id: chargingSymbol;

					anchors {
						top: parent.top;
						topMargin: 3;
						horizontalCenter: parent.horizontalCenter;
						alignWhenCentered: false;
					}

					visible: false;
					width: parent.width / 1.5;
					height: parent.height / 1.5;
					asynchronous: true;
					asynchronousShapes: true;
					preferredRendererType: VectorImage.CurveRenderer;
					source: "root:/Icons/battery/charging_symbol.svg";
				}

				MultiEffect {
					anchors.fill: chargingSymbol;

					visible: UPower.displayDevice.state === UPowerDeviceState.Charging;
					source: chargingSymbol;
					colorization: 1.0;
					colorizationColor: indicator.color;

					Fade on visible {}
				}
			}

			TextMetrics {
				id: percentageTextMetrics;

				font: percentageText.font;
				text: "100%";
			}

			Text {
				id: percentageText;

				anchors {
					verticalCenter: parent.verticalCenter;
					right: parent.right;
				}

				font {
					family: Config.options.general.font.family;
					pixelSize: Config.options.general.font.normalSize;
				}
				text: `${root.percentage}%`;
				color: Utilities.contrastTextColor(rootRectangle.color);
				width: percentageTextMetrics.advanceWidth;
				horizontalAlignment: Text.AlignHCenter;
			}

			Timer {
				id: humanizeTimer;

				repeat: true;

				onTriggered: {

					if (root.isCharging) {
						timeToMetrics.text = root.full;
						timeTo.text = root.full;
					} else {
						timeToMetrics.text = root.empty;
						timeTo.text = root.empty;
					}
				}
			}

			TextMetrics {
				id: timeToMetrics;

				font: timeTo.font;
				text: root.isCharging ? root.full : root.empty;
			}

			Text {
				id: timeTo;

				anchors {
					verticalCenter: parent.verticalCenter;
					right: parent.right;
					rightMargin: root.spacing;
				}

				visible: false;
				font {
					family: Config.options.general.font.family;
					pixelSize: Config.options.general.font.normalSize;
				}
				text: root.isCharging ? root.full : root.empty;
				color: Utilities.contrastTextColor(rootRectangle.color);
				width: timeToMetrics.advanceWidth;
				horizontalAlignment: Text.AlignHCenter;
			}

			Timer {
				id: switchTimer;

				interval: Config.options.general.hoverDelay;
				onTriggered: {
					switchText.stop();
					switchText.fromTarget = percentageText;
					switchText.toTarget = timeTo;
					switchText.start();

					humanizeTimer.start();
				}
			}

			MouseArea {
				anchors.fill: parent;

				enabled: UPower.displayDevice.timeToFull > 0 || UPower.displayDevice.timeToEmpty;
				hoverEnabled: true;

				onEntered: {
					rootRectangle.color = Config.colors.general.hovered;

					switchTimer.start();
				}
				onExited: {
					rootRectangle.color = Config.colors.background.normal;

					switchTimer.stop();

					switchText.stop();
					switchText.fromTarget = timeTo;
					switchText.toTarget = percentageText;
					switchText.start();

					humanizeTimer.stop();
				}
			}
		}
	}
}
