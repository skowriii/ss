import QtQuick
import qs.Common
import qs.Common.Components.Settings

SettingsPage {
    SettingsSubsection {
        title: "General";

        SettingsColorDialog {

        }

        SettingsColorDialog {

        }

    SettingsSubsection {
        title: "Background";

        SettingsColorDialog {
            title: "Normal";
            value: Config.colors.background.normal;

            onValueChanged: Config.colors.background.normal = this.value;
        }

        SettingsColorDialog {
            title: "Light";
            value: Config.colors.background.light;

            onValueChanged: Config.colors.background.light = this.value;
        }

        SettingsColorDialog {
            title: "Dark";
            value: Config.colors.background.dark;

            onValueChanged: Config.colors.background.dark = this.value;
        }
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
