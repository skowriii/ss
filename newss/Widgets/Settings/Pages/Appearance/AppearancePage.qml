import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    Column {
        width: parent?.width;
        spacing: 5;

        SettingsTextInput {
            title: "Corner Radius";
            value: Config.options.appearance.cornerRadius;

            onValueChanged: Config.options.appearance.cornerRadius = this.value;
        }
    }

    Column {
        width: parent?.width;
        spacing: 5;

        Text {
            font {
                family: Config.options.general.font.family;
                pixelSize: Config.options.general.font.hugeSize;
            }

            text: "Animations";
            color: Config.colors.general.foreground;
            bottomPadding: 15;
        }

        SettingsTextInput {
            title: "Duration";
            value: Config.options.appearance.animations.duration;

            onValueChanged: Config.options.appearance.animations.duration = this.value;
        }
    }
}
