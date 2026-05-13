import Quickshell
import Quickshell.Widgets
import QtQuick
import qs.Common

Loader {
    id: clockRoot;

    property var defaultLocale: Qt.locale();

    active: Config.options.clock.enabled;
    sourceComponent: Component {
        ClippingRectangle {
            id: clockBackground;

            anchors.centerIn: parent;

            width: timeText.width;
            height: Config.options.statusBar.height * 0.8;
            radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;
            color: Config.colors.background.normal;

            Behavior on color {
                ColorAnimation { duration: Config.options.appearance.animations.duration; }
            }

            Behavior on width {
                NumberAnimation { duration: Config.options.appearance.animations.duration; }
            }

            SequentialAnimation {
                id: switchText;

                property Item hideTarget;
                property Item showTarget;

                OpacityAnimator {
                    target: switchText.hideTarget;
                    from: 1;
                    to: 0;
                    duration: Config.options.appearance.animations.duration;
                }

                ScriptAction { script: switchText.hideTarget.visible = false; }

                ScriptAction {
                    script: {
                        clockBackground.width = switchText.showTarget.width;

                        switchText.showTarget.visible = true;
                    }
                }

                OpacityAnimator {
                    target: switchText.showTarget;
                    from: 0;
                    to: 1;
                    duration: Config.options.appearance.animations.duration;
                }
            }

            SystemClock {
                id: clock;

                precision: {
                    if (Config.options.clock.showSeconds || Config.options.clock.customFormat !== "")
                        return SystemClock.Seconds;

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
                    if (Config.options.clock.customFormat !== "")
                        return Qt.formatDateTime(clock.date, Config.options.clock.customFormat);
                    else if (Config.options.clock.showSeconds)
                        return Qt.formatTime(clock.date, "hh:mm:ss");
                    else
                        return Qt.formatTime(clock.date, clockRoot.defaultLocale);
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
                id: switchToDateTimer;

                interval: Config.options.general.hoverDelay;

                onTriggered: {
                    if (clockMouseArea.containsMouse) {
                        switchText.stop();
                        switchText.hideTarget = timeText;
                        switchText.showTarget = dateText;
                        switchText.start();
                    }
                }
            }

            MouseArea {
                id: clockMouseArea;

                anchors.fill: parent;

                visible: Config.options.clock.customFormat === "";
                hoverEnabled: true;

                onEntered: {
                    clockBackground.color = Config.colors.general.hovered;

                    switchToDateTimer.start();
                }
                onExited: {
                    clockBackground.color = Config.colors.background.normal;

                    switchText.stop();
                    switchText.hideTarget = dateText;
                    switchText.showTarget = timeText;
                    switchText.start();
                }
            }
        }
    }
}
