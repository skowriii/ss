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

            text: "General";
            color: Config.colors.general.foreground;
            bottomPadding: 15;
        }

        SettingsColorDialog {
            title: "Background";
            value: Config.colors.general.background;

            onValueChanged: Config.colors.general.background = this.value;
        }

        SettingsColorDialog {
            title: "Secondary Background";
            value: Config.colors.general.secondaryBackground;

            onValueChanged: Config.colors.general.secondaryBackground = this.value;
        }

        SettingsColorDialog {
            title: "Secondary Background Darkened";
            value: Config.colors.general.secondaryBackgroundDarkened;

            onValueChanged: Config.colors.general.secondaryBackgroundDarkened = this.value;
        }

        SettingsColorDialog {
            title: "Foreground";
            value: Config.colors.general.foreground;

            onValueChanged: Config.colors.general.foreground = this.value;
        }

        SettingsColorDialog {
            title: "Border Active";
            value: Config.colors.general.borderActive;

            onValueChanged: Config.colors.general.borderActive = this.value;
        }

        SettingsColorDialog {
            title: "Border Inactive";
            value: Config.colors.general.borderInactive;

            onValueChanged: Config.colors.general.borderInactive = this.value;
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

            text: "Button";
            color: Config.colors.general.foreground;
            bottomPadding: 15;
        }

        SettingsColorDialog {
            title: "Background";
            value: Config.colors.button.background;

            onValueChanged: Config.colors.button.background = this.value;
        }

        SettingsColorDialog {
            title: "Selected";
            value: Config.colors.button.selected;

            onValueChanged: Config.colors.button.selected = this.value;
        }

        SettingsColorDialog {
            title: "Hovered";
            value: Config.colors.button.hovered;

            onValueChanged: Config.colors.button.hovered = this.value;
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

            text: "Dropdown";
            color: Config.colors.general.foreground;
            bottomPadding: 15;
        }

        SettingsColorDialog {
            title: "Active";
            value: Config.colors.dropdown.active;

            onValueChanged: Config.colors.dropdown.active = this.value;
        }

        SettingsColorDialog {
            title: "Inactive";
            value: Config.colors.dropdown.inactive;

            onValueChanged: Config.colors.dropdown.inactive = this.value;
        }
    }
}
