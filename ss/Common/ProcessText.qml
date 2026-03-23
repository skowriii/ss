import Quickshell
import Quickshell.Io
import QtQuick
import qs

Text {
    id: processText;

    required property string processCommand;

    property alias stdout: process.stdout;
    property alias running: process.running;

    color: Config.colors.foreground;

    Behavior on opacity {
        OpacityAnimator { duration: Config.animationDuration; }
    }

    Process {
        id: process;

        running: true;
        command: [ "sh", "-c", processText.processCommand ];
    }
}
