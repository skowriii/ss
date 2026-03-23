//@ pragma Env QSG_RENDER_LOOP=threaded
//@ pragma UseQApplication

import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.Widgets.StatusBar
import qs.Widgets.VolumeOSD

ShellRoot {
    id: root;

    property bool hasFullscreen: Hyprland.focusedWorkspace?.hasFullscreen;

    VolumeOSD {}

    Loader {
        active: !root.hasFullscreen;
        sourceComponent: StatusBar {}
        visible: active;
    }
}
