import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    SettingsSubsection {
        title: "Rounding";

        SettingsDropdown {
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

        SettingsTextInput {
            title: "Corner Radius";
            value: Config.options.appearance.rounding.cornerRadius;

            onValueChanged: Config.options.appearance.rounding.cornerRadius = this.value;
        }
    }

    SettingsSubsection {
        title: "Animations";

        SettingsTextInput {
            title: "Duration";
            value: Config.options.appearance.animations.duration;

            onValueChanged: Config.options.appearance.animations.duration = this.value;
        }
    }
}
