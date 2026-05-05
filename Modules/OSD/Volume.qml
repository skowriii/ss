import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import QtQuick
import QtQuick.Effects
import qs.Common

LazyLoader {
    id: volumeRoot;

    active: Config.options.osd.volume.enabled;

    PanelWindow {
        anchors {
            top: Config.options.statusBar.position === "bottom";
            bottom: Config.options.statusBar.position === "top";
        }
        margins {
            top: Config.options.statusBar.position === "bottom" ? 50 : 0;
            bottom: Config.options.statusBar.position === "top" ? 50 : 0;
        }

        WlrLayershell.namespace: "ss:osd:volume";
        WlrLayershell.layer: WlrLayer.Overlay;

        implicitWidth: background.width + 50;
        implicitHeight: background.height + 50;
        screen: Utilities.screenFor(Hyprland.focusedMonitor);
        exclusionMode: ExclusionMode.Ignore;
        color: "transparent";

        Rectangle {
            id: background;

            anchors.centerIn: parent;

            width: 300;
            height: 50;
            color: Qt.alpha(Config.colors.background.normal, 0.75);
            radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

            RectangularShadow {
                anchors.fill: parent;

                blur: 1.2 * 10; // 1.2 for CSS blur as per RectangularShadow docs
                cached: true;
                radius: background.radius;
                spread: 10;
                color: Qt.alpha("black", 0.75);
                z: -100;
            }
        }
    }
}
