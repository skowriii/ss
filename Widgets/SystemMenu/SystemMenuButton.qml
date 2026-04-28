import Quickshell
import QtQuick
import qs
import qs.Common

SmallButton {
    id: systemMenuButton;

    property alias systemMenu: _systemMenu;

    function getIcon() {
        if (_systemMenu.open)
        return Utilities.checkStatusBarAtTop() ? "root:/icons/arrow/arrow_up.svg"
                                               : "root:/icons/arrow/arrow_down.svg";
        else
        return Utilities.checkStatusBarAtTop() ? "root:/icons/arrow/arrow_down.svg"
                                               : "root:/icons/arrow/arrow_up.svg";
    }

    icon.source: getIcon();
    icon.color: Config.colors.foreground;

    mouseArea {
        onClicked: {
            _systemMenu.toggle();
        }
    }

    SystemMenu {
        id: _systemMenu;

        systemMenuButton: systemMenuButton;
    }
}
