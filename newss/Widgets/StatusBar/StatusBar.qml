import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Common

Variants {
    model: Quickshell.screens;

    LazyLoader {
        default property ShellScreen modelData;

        active: !Hyprland.focusedWorkspace?.activeToplevel?.wayland?.fullscreen;

        PanelWindow {
            default property ShellScreen modelData;

            anchors {
                top: Config.options.statusBar.position === "top" ? true : false;
                left: true;
                bottom: Config.options.statusBar.position === "bottom" ? true : false;
                right: true;
            }

            WlrLayershell.namespace: "ss:statusBar";

            color: Config.colors.general.background;
            screen: modelData;
            implicitHeight: Config.options.statusBar.height;
        }
    }
}
