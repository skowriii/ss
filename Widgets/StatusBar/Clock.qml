import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import qs

ClippingRectangle {
    id: clock;

    property var locale: Qt.locale();
    property date currentDate: new Date();
    property string time: Qt.formatTime(systemClock.date,
                                        Config.timeFormat === "" ? this.locale
                                                                : Config.timeFormat);
    property string extendedDate: this.currentDate.toLocaleDateString(this.locale,
                                                                 Config.dateFormat === "" ? this.locale.LongFormat
                                                                                         : Config.dateFormat);
    property string currentText: "timeText";

    function transitionText(fromText: Text, toText: Text): void {
        fromText.visible = false;
        toText.visible = true;

        animateImplicitWidth.from = fromText.implicitWidth;
        animateImplicitWidth.to = toText.implicitWidth;

        this.implicitWidth = toText.implicitWidth;

        animateText.target = toText;

        animateClock.start();

        this.currentText = toText.objectName;
    }

    anchors.verticalCenter: parent.verticalCenter;

    implicitWidth: timeText.implicitWidth;
    implicitHeight: timeText.implicitHeight;
    radius: Config.widgetBorderRadius;
    color: Config.colors.secondaryBackground;

    ParallelAnimation {
        id: animateClock;

        PropertyAnimation {
            id: animateImplicitWidth;

            target: clock;
            property: "implicitWidth";
            duration: Config.animationDuration;
            easing.type: Config.animationEasingType;
        }
        PropertyAnimation {
            id: animateText;

            property: "opacity";
            from: 0;
            to: 1;
            duration: Config.animationDuration;
        }
    }

    Timer {
        id: transitionTimer;

        interval: Config.hoverDelay;

        onTriggered: {
            if (clockMouseArea.containsMouse)
                clock.transitionText(timeText, dateText);
        }
    }

    MouseArea {
        id: clockMouseArea;

        anchors.fill: parent;

        hoverEnabled: true;
        acceptedButtons: Qt.NoButton;

        onEntered: {
            transitionTimer.start();
        }
        onExited: {
            if (clock.currentText === "dateText")
                clock.transitionText(dateText, timeText);
        }
    }

    Text {
        id: timeText;

        anchors.fill: parent;

        objectName: "timeText";
        text: clock.time;
        font.pixelSize: Config.fontSize;
        color: Config.colors.foreground;
        verticalAlignment: Text.AlignVCenter;
        horizontalAlignment: Text.AlignHCenter;
        topPadding: Config.widgetTopBottomPadding;
        bottomPadding: Config.widgetTopBottomPadding;
        leftPadding: Config.widgetLeftRightPadding;
        rightPadding: Config.widgetLeftRightPadding;
    }

    Text {
        id: dateText;

        anchors.fill: parent;

        objectName: "dateText";
        text: clock.extendedDate;
        elide: Text.ElideRight;
        font.pixelSize: Config.fontSize;
        color: Config.colors.foreground;
        verticalAlignment: Text.AlignVCenter;
        horizontalAlignment: Text.AlignHCenter;
        topPadding: Config.widgetTopBottomPadding;
        bottomPadding: Config.widgetTopBottomPadding;
        leftPadding: Config.widgetLeftRightPadding;
        rightPadding: Config.widgetLeftRightPadding;
        visible: false;
    }

    SystemClock {
        id: systemClock;

        precision: SystemClock.Minutes;
    }
}
