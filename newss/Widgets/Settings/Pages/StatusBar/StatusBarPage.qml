import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    Column {
        width: parent?.width;
        spacing: 5;

        SettingsDropdown {
            title: "Position";
            values: ["top", "bottom"];

            onActivatedChanged: Config.options.statusBar.position = this.activated;

            Component.onCompleted: {
                this.currentActivated = Config.options.statusBar.position;
            }
        }

        SettingsTextInput {
            title: "Height";
            value: Config.options.statusBar.height;

            onValueChanged: Config.options.statusBar.height = this.value;
        }
    }
}
