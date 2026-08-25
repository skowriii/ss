pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

Singleton {
	signal buttonClicked(mouse: MouseEvent);
	signal commandsChanged(numberOfCommands: int);
}
