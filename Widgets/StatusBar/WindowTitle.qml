import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import qs

ClippingRectangle {
    id: windowTitle;

    readonly property Toplevel activeWindow: ToplevelManager.activeToplevel;
    readonly property HyprlandWorkspace activeWorkspace: Hyprland.focusedWorkspace;

    function show(): void {
        windowTitleText.opacity = 1;

        windowTitle.implicitHeight = windowTitleText.implicitHeight;
    }

    function hide(): void {
        windowTitleText.opacity = 0;

        windowTitle.implicitHeight = 0;
    }

    function toggleActiveWorkspace(): void {
        if (windowTitle.activeWorkspace?.toplevels.values.length === 0)
            windowTitle.hide();
        else
            windowTitle.show();
    }

    anchors.centerIn: parent;

    implicitHeight: windowTitleText.implicitHeight;
    implicitWidth: Config.windowTitleMaxWidth > 0 ? Config.windowTitleMaxWidth : Hyprland.focusedMonitor?.width / 3;
    color: Config.colors.secondaryBackground;
    radius: Config.widgetBorderRadius;

    Behavior on implicitHeight {
        NumberAnimation {
            duration: Config.animationDuration;
            easing.type: Config.animationEasingType;
        }
    }

    Connections {
        target: Hyprland;
        function onFocusedWorkspaceChanged() {
            windowTitle.toggleActiveWorkspace();
        }
    }

    Connections {
        target: windowTitle.activeWorkspace;
        function onHasFullscreenChanged() {
            windowTitle.show();
        }
    }

    Component.onCompleted: {
        windowTitle.toggleActiveWorkspace();
    }

    Text {
        id: windowTitleText;

        anchors.fill: parent;

        text: windowTitle.activeWindow?.activated ? windowTitle.activeWindow?.title : "";
        font.pixelSize: Config.fontSize;
        color: Config.colors.foreground;
        elide: Text.ElideRight;
        verticalAlignment: Text.AlignVCenter;
        horizontalAlignment: Text.AlignHCenter;
        topPadding: Config.widgetTopBottomPadding;
        bottomPadding: Config.widgetTopBottomPadding;
        leftPadding: Config.widgetLeftRightPadding;
        rightPadding: Config.widgetLeftRightPadding;

        Behavior on opacity {
            OpacityAnimator { duration: Config.animationDuration; }
        }

        onTextChanged: {
            this.opacity = 0;
            this.opacity = 1;

            if (!windowTitle.activeWindow?.activated)
                windowTitle.hide();
            else
                windowTitle.show();
        }
    }
}
