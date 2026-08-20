pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

Singleton {
	signal powerMenuButtonClicked(mouse: MouseEvent);
}
