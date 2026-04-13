import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    SettingsSubsection {
        SettingsTextInput {
            title: "Corner Radius";
            value: Config.options.appearance.cornerRadius;

            onValueChanged: Config.options.appearance.cornerRadius = this.value;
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
