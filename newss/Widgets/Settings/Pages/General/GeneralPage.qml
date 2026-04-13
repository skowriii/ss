import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    Column {
        width: parent?.width;
        spacing: 5;

        Text {
            font {
                family: Config.options.general.font.family;
                pixelSize: Config.options.general.font.hugeSize;
            }

            text: "Font";
            color: Config.colors.general.foreground;
            bottomPadding: 15;
        }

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
}
