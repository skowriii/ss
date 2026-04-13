import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    Column {
        width: parent?.width;
        spacing: 5;

        SettingsDropdown {
            title: "Open Settings";
            values: ["enabled", "disabled"];

            onActivatedChanged: {
                if (this.activated === "enabled")
                    Config.options.globalShortcuts.openSettings = true;
                else
                    Config.options.globalShortcuts.openSettings = false;
            }

            Component.onCompleted: {
                this.currentActivated = Config.options.globalShortcuts.openSettings === true ? this.values[0]
                                                                                             : this.values[1]
            }
        }
    }
}
