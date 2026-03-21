pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import qs

Singleton {
    // General Settings
    readonly property string backgroundColor: Colors.backgroundColor;
    readonly property string secondaryBackgroundColor: Colors.secondaryBackgroundColor;
    readonly property string hoverSecondaryBackgroundColor: Colors.hoverSecondaryBackgroundColor;
    readonly property string foregroundColor: Colors.foregroundColor;
    readonly property string hoverForegroundColor: Colors.hoverForegroundColor;
    readonly property string secondaryForegroundColor: Colors.secondaryForegroundColor;
    readonly property string hoverSecondaryForegroundColor: Colors.hoverSecondaryForegroundColor;
    // readonly property string backgroundColor: "#222231";
    // readonly property string secondaryBackgroundColor: "#171722";
    // readonly property string hoverSecondaryBackgroundColor: "#12121a";
    // readonly property string foregroundColor: "#e4e4e4";
    // readonly property string hoverForegroundColor: "#a4a4a4";
    // readonly property string secondaryForegroundColor: "#ff5d5d";
    // readonly property string hoverSecondaryForegroundColor: "#dd4040";
    // readonly property string backgroundColor: "#32302f";
    // readonly property string secondaryBackgroundColor: "#282828";
    // readonly property string hoverSecondaryBackgroundColor: "#1d2021";
    // readonly property string foregroundColor: "#fbf1c7";
    // readonly property string hoverForegroundColor: "#f9f5d7";
    // readonly property string secondaryForegroundColor: "#cc241d";
    // readonly property string hoverSecondaryForegroundColor: "#9d0006";

    readonly property int fontSize: 20;
    readonly property int hoverDelay: 1000; // in milliseconds
    readonly property int rowSpacing: 5;

    // SmallButton Settings
    readonly property int smallButtonIconSize: 20;

    // BigButton Settings
    readonly property int bigButtonSize: 75;

    // Widget Settings
    readonly property double widgetBorderRadius: 7.5;

    readonly property int widgetTopBottomPadding: 1;
    readonly property int widgetLeftRightPadding: 10;

    // Animation Settings
    readonly property int animationDuration: 300;
    readonly property int animationEasingType: Easing.OutQuad;

    // StatusBar Settings
    readonly property string statusBarPosition: ""; // "top" or "bottom", empty means "top"

    readonly property int statusBarHeight: 40;
    readonly property int statusBarSpaceFromEdge: 10;

    // Workspaces Settings
    readonly property bool enableWorkspaces: true;

    readonly property int workspacesRowSpacing: 15;

    // WindowTitle Settings
    readonly property bool enableWindowTitle: true;

    readonly property int windowTitleMaxWidth: 0; // <= 0 means (monitor width / 3)

    // Clock Settings
    readonly property bool enableClock: true;

    readonly property string timeFormat: ""; // empty means your locale's default format
    readonly property string dateFormat: "dddd, d MMMM yyyy"; // empty means your locale's default format

    // SystemTray Settings
    readonly property bool enableSystemTray: true;

    // BatteryIndicator Settings
    readonly property bool enableBatteryIndicator: true;

    /* PowerMenu Settings
     *
     * Set command of any button to an empty string to disable and remove that button.
     *
     */
    readonly property string powerMenuShutdownCommand: "systemctl poweroff";
    readonly property string powerMenuRebootCommand: "systemctl reboot";
    readonly property string powerMenuLockCommand: "hyprlock --grace 10";
    readonly property string powerMenuLogOutCommand: "hyprctl dispatch exit";
    readonly property string powerMenuSuspendCommand: "systemctl suspend";
}
