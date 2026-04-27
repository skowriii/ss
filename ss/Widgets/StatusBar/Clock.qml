import Quickshell
import QtQuick
import qs.Common

Loader {
    id: clockRoot;

    property var defaultLocale: Qt.locale();

    active: Config.options.clock.enabled;
    sourceComponent: Component {
        Rectangle {
            id: clockBackground;

            anchors.centerIn: parent;

            width: timeText.width;
            height: Config.options.statusBar.height - 10;
            radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;
            color: Config.colors.general.background;

            Behavior on color {
                ColorAnimation { duration: Config.options.appearance.animations.duration; }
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
                color: Config.colors.general.foreground;
                padding: 10;

                onWidthChanged: clockBackground.width = this.width;
                onHeightChanged: clockBackground.height = this.height;

                OpacityAnimator {
                    id: hideTimeText;

                    target: timeText;
                    from: 1;
                    to: 0;
                    duration: Config.options.appearance.animations.duration;

                    onFinished: {
                        timeText.visible = false;

                        showDateText.start();
                    }
                }

                OpacityAnimator {
                    id: showTimeText;

                    target: timeText;
                    from: 0;
                    to: 1;
                    duration: Config.options.appearance.animations.duration;

                    onStarted: {
                        clockBackground.width = timeText.width;
                        clockBackground.height = timeText.height;

                        timeText.visible = true;
                    }
                }
            }

            Text {
                id: dateText;

                anchors.centerIn: parent;

                font {
                    family: Config.options.general.font.family;
                    pixelSize: Config.options.general.font.normalSize;
                }

                text: Qt.formatDate(clock.date, clockRoot.defaultLocale);
                color: Config.colors.general.foreground;
                padding: 10;
                opacity: 0;
                visible: false;

                OpacityAnimator {
                    id: hideDateText;

                    target: dateText;
                    from: 1;
                    to: 0;
                    duration: Config.options.appearance.animations.duration;

                    onFinished: {
                        dateText.visible = false;

                        showTimeText.start();
                    }
                }

                OpacityAnimator {
                    id: showDateText;

                    target: dateText;
                    from: 0;
                    to: 1;
                    duration: Config.options.appearance.animations.duration;

                    onStarted: {
                        clockBackground.width = dateText.width;
                        clockBackground.height = dateText.height;

                        dateText.visible = true;
                    }
                }
            }

            Timer {
                id: switchToDateTimer;

                interval: Config.options.general.hoverDelay;

                onTriggered: {
                    if (clockMouseArea.containsMouse)
                        hideTimeText.start();
                }
            }

            MouseArea {
                id: clockMouseArea;

                anchors.fill: parent;

                visible: Config.options.clock.customFormat === "";
                hoverEnabled: true;

                onEntered: {
                    clockBackground.color = Config.colors.general.secondaryBackground;

                    switchToDateTimer.start();
                }
                onExited: {
                    clockBackground.color = Config.colors.general.background;

                    hideDateText.start();
                }
            }
        }
    }
}
