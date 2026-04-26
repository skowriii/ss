import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    SettingsSubsection {
        title: "Font";

        SettingsTextInput {
            title: "Family";
            value: Config.options.general.font.family;

            onValueChanged: Config.options.general.font.family = this.value;
        }

        SettingsTextInput {
            title: "Small Size";
            value: Config.options.general.font.smallSize;

            onValueChanged: Config.options.general.font.smallSize = this.value;
        }

        SettingsTextInput {
            title: "Normal Size";
            value: Config.options.general.font.normalSize;

            onValueChanged: Config.options.general.font.normalSize = this.value;
        }

        SettingsTextInput {
            title: "Big Size";
            value: Config.options.general.font.bigSize;

            onValueChanged: Config.options.general.font.bigSize = this.value;
        }

        SettingsTextInput {
            title: "Huge Size";
            value: Config.options.general.font.hugeSize;

            onValueChanged: Config.options.general.font.hugeSize = this.value;
        }
    }

    SettingsSubsection {
        SettingsTextInput {
            title: "Hover Delay";
            tip: "Actions that require hovering will be performed only after this time in milliseconds."
            value: Config.options.general.hoverDelay;

            onValueChanged: Config.options.general.hoverDelay = this.value;
        }
    }
}
