pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import QtCore
import qs.Common

Singleton {
    readonly property string configDirectory: StandardPaths.standardLocations(StandardPaths.ConfigLocation)[0];

    readonly property string shellConfigDirectory: Utilities.trimFileProtocol(`${configDirectory}/ss`);
    readonly property string shellConfig: `${shellConfigDirectory}/Config.json`;
    readonly property string shellColorsConfig: `${shellConfigDirectory}/Colors.json`;

    Component.onCompleted: {
        Quickshell.execDetached(["mkdir", "-p", `${shellConfigDirectory}`]);
    }
}
