import Quickshell
import QtQuick
import QtQuick.Controls
import qs
import qs.Common

SmallButton {
    id: powerButton;

    icon.source: "root:/icons/powermenu/shutdown.svg";
    icon.color: Config.colors.foreground;

    mouseArea {
        onClicked: {
            powerMenu.toggle();
        }
    }

    PowerMenu {
        id: powerMenu;

        PowerCommand {
            iconSource: "root:/icons/powermenu/shutdown.svg";
            processCommand: Config.powerMenuShutdownCommand;
        }
        PowerCommand {
            iconSource: "root:/icons/powermenu/reboot.svg";
            processCommand: Config.powerMenuRebootCommand;
        }
        PowerCommand {
            iconSource: "root:/icons/powermenu/lock.svg";
            processCommand: Config.powerMenuLockCommand;
        }
        PowerCommand {
            iconSource: "root:/icons/powermenu/logout.svg";
            processCommand: Config.powerMenuLogOutCommand;
        }
        PowerCommand {
            iconSource: "root:/icons/powermenu/sleep.svg";
            processCommand: Config.powerMenuSuspendCommand;
        }
    }
}
