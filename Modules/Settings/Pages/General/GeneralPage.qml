import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
    Subsection {
        title: "Font";

        TextInput {
            title: "Family";
            value: Config.options.general.font.family;

            onValueChanged: Config.options.general.font.family = this.value;
        }

        TextInput {
            title: "Small Size";
            value: Config.options.general.font.smallSize;

            onValueChanged: Config.options.general.font.smallSize = this.value;
        }

        TextInput {
            title: "Normal Size";
            value: Config.options.general.font.normalSize;

            onValueChanged: Config.options.general.font.normalSize = this.value;
        }

        TextInput {
            title: "Big Size";
            value: Config.options.general.font.bigSize;

            onValueChanged: Config.options.general.font.bigSize = this.value;
        }

        TextInput {
            title: "Huge Size";
            value: Config.options.general.font.hugeSize;

            onValueChanged: Config.options.general.font.hugeSize = this.value;
        }
    }

    Subsection {
        TextInput {
            title: "Hover Delay";
            tip: "Actions that require hovering will be performed only after this time in milliseconds."
            value: Config.options.general.hoverDelay;

            onValueChanged: Config.options.general.hoverDelay = this.value;
        }

        Dropdown {
            title: "Settings Button";
            values: ["show", "hide"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.general.settingsButton = true;
                else
                    Config.options.general.settingsButton = false;
            }

            Component.onCompleted: {
                this.currentActivated = Config.options.general.settingsButton ? this.values[0] : this.values[1];
            }
        }
    }
}
