pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

Singleton {
    readonly property string backgroundColor: "#0E0E0F";
    readonly property string secondaryBackgroundColor: "#5E7D3A";
    readonly property string hoverSecondaryBackgroundColor: "#455529";
    readonly property string foregroundColor: "#FCF9E9";
    readonly property string hoverForegroundColor: "#A9A796";
    readonly property string secondaryForegroundColor: "#B6A751";
    readonly property string hoverSecondaryForegroundColor: "#796F36";
}
