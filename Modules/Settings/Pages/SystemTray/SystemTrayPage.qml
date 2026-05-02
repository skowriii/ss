import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
    Subsection {
        Dropdown {
            title: "Enabled";
            values: ["true", "false"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.systemTray.enabled = true;
                else
                    Config.options.systemTray.enabled = false;
            }

            Component.onCompleted: {
                this.currentActivated = Config.options.systemTray.enabled === true ? values[0] : values[1];
            }
        }

        TextInput {
            title: "Spacing";
            value: Config.options.systemTray.spacing;

            onValueChanged: Config.options.systemTray.spacing = this.value;
        }
    }
}
