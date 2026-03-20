pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

Singleton {
    readonly property string backgroundColor: "#100F17";
    readonly property string secondaryBackgroundColor: "#DE3845";
    readonly property string hoverSecondaryBackgroundColor: "#B33640";
    readonly property string foregroundColor: "#FEEBE1";
    readonly property string hoverForegroundColor: "#AC998E";
    readonly property string secondaryForegroundColor: "#F69B66";
    readonly property string hoverSecondaryForegroundColor: "#BE532D";
}
