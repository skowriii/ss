pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

Singleton {
    readonly property QtObject colors: QtObject {
        readonly property color background: "#0E0E0F";
        readonly property color secondaryBackground: "#5E7D3A";
        readonly property color hoverSecondaryBackground: "#455529";
        readonly property color foreground: "#FCF9E9";
        readonly property color hoverForeground: "#A9A796";
        readonly property color secondaryForeground: "#B6A751";
        readonly property color hoverSecondaryForeground: "#796F36";
    }
}
