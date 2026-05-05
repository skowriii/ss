pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Hyprland

Singleton {
    // https://github.com/end-4/dots-hyprland/blob/main/dots/.config/quickshell/ii/modules/common/functions/FileUtils.qml#L12
    function trimFileProtocol(file: string): string {
        let newFile = file;
        if (typeof newFile !== "string")
            newFile = file.toString();

        return newFile.startsWith("file://") ? newFile.slice(7) : newFile;
    }

    function screenFor(monitor: HyprlandMonitor): ShellScreen {
        Quickshell.screens.forEach(screen => {
            if (screen.name === monitor.name)
                return screen;
        });
    }
}
