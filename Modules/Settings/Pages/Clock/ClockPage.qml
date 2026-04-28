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
                    Config.options.clock.enabled = true;
                else
                    Config.options.clock.enabled = false;
            }

            Component.onCompleted: {
                this.currentActivated = Config.options.clock.enabled === true ? this.values[0] : this.values[1];
            }
        }

        Dropdown {
            title: "Seconds";
            values: ["show", "hide"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.clock.showSeconds = true;
                else
                    Config.options.clock.showSeconds = false;
            }

            Component.onCompleted: {
                this.currentActivated = Config.options.clock.showSeconds === true ? this.values[0] : this.values[1];
            }
        }

        TextInput {
            title: "Custom Format";
            tip: "Supports showing both date and time, disables hover behavior.";
            value: Config.options.clock.customFormat;

            onValueChanged: Config.options.clock.customFormat = this.value;
        }
    }
}
