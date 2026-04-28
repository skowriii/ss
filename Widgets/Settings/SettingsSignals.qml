pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

Singleton {
    signal settingsButtonClicked(mouse: MouseEvent);
}
