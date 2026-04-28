import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
    Subsection {
        title: "Rounding";

        Dropdown {
            title: "Enabled";
            values: ["true", "false"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.appearance.rounding.enabled = true;
                else
                    Config.options.appearance.rounding.enabled = false;
            }

            Component.onCompleted: {
                this.currentActivated = Config.options.appearance.rounding.enabled === true ? values[0] : values[1];
            }
        }

        TextInput {
            title: "Corner Radius";
            value: Config.options.appearance.rounding.cornerRadius;

            onValueChanged: Config.options.appearance.rounding.cornerRadius = this.value;
        }
    }

    Subsection {
        title: "Animations";

        TextInput {
            title: "Duration";
            value: Config.options.appearance.animations.duration;

            onValueChanged: Config.options.appearance.animations.duration = this.value;
        }
    }
}
