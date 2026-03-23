import Quickshell
import Quickshell.Services.SystemTray as SysTray
import QtQuick
import qs
import qs.Common

SmallButton {
    id: systemTrayButton;

    property alias systemTray: _systemTray;

    function getIcon(): string {
        if (_systemTray.open)
            return "root:/icons/arrow/arrow_right.svg";
        else
            return "root:/icons/arrow/arrow_left.svg";
    }

    icon.source: getIcon();
    icon.color: Config.colors.foreground;

    visible: SysTray.SystemTray.items.values.length > 0;

    mouseArea {
        onClicked: {
            _systemTray.toggle();
        }
    }

    SystemTray {
        id: _systemTray;

        anchors {
            right: systemTrayButton.left;
        }

        systemTrayButton: systemTrayButton;
    }
}
