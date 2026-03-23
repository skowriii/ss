import Quickshell.Io
import QtQuick
import QtQuick.Controls
import qs

Item {
    id: powerCommand;

    property string iconName;
    property string iconSource;
    property string processCommand: "";
    property bool askForConfirmation: true;
    property bool confirmationState: false;

    function execute(): void {
        powerCommandProcess.running = true;
    }

    Process {
        id: powerCommandProcess;

        running: false;
        command: [ "sh", "-c", powerCommand.processCommand ];
    }
}
