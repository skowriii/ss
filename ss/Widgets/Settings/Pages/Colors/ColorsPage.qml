import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    SettingsSubsection {
        title: "General";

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

        }

    SettingsSubsection {
        title: "Border";

        SettingsColorDialog {
            title: "Active";
            value: Config.colors.border.active;

            onValueChanged: Config.colors.border.active = this.value;
        }

        SettingsColorDialog {
            title: "Inactive";
            value: Config.colors.border.inactive;

            onValueChanged: Config.colors.border.inactive = this.value;
        }
    }

    SettingsSubsection {
        title: "Button";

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

    SettingsSubsection {
        title: "Dropdown";

        SettingsColorDialog {
            title: "Background";
            value: Config.colors.dropdown.background;

            onValueChanged: Config.colors.dropdown.background = this.value;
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

    SettingsSubsection {
        title: "Workspaces";

        SettingsColorDialog {
            title: "Active";
            value: Config.colors.workspaces.active;

            onValueChanged: Config.colors.workspaces.active = this.value;
        }

        SettingsColorDialog {
            title: "Inactive";
            value: Config.colors.workspaces.inactive;

            onValueChanged: Config.colors.workspaces.inactive = this.value;
        }

        SettingsColorDialog {
            title: "Hovered";
            value: Config.colors.workspaces.hovered;

            onValueChanged: Config.colors.workspaces.hovered = this.value;
        }
    }
}
