import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
    Subsection {
        title: "General";

        ColorDialog {
            title: "Foreground";
            value: Config.colors.general.foreground;

            onValueChanged: Config.colors.general.foreground = this.value;
        }

        ColorDialog {
            title: "Hovered";
            value: Config.colors.general.hovered;

            onValueChanged: Config.colors.general.hovered = this.value;
        }
    }

    Subsection {
        title: "Background";

        ColorDialog {
            title: "Normal";
            value: Config.colors.background.normal;

            onValueChanged: Config.colors.background.normal = this.value;
        }

        ColorDialog {
            title: "Light";
            value: Config.colors.background.light;

            onValueChanged: Config.colors.background.light = this.value;
        }

        ColorDialog {
            title: "Dark";
            value: Config.colors.background.dark;

            onValueChanged: Config.colors.background.dark = this.value;
        }
    }

    Subsection {
        title: "Border";

        ColorDialog {
            title: "Active";
            value: Config.colors.border.active;

            onValueChanged: Config.colors.border.active = this.value;
        }

        ColorDialog {
            title: "Inactive";
            value: Config.colors.border.inactive;

            onValueChanged: Config.colors.border.inactive = this.value;
        }
    }

    Subsection {
        title: "Button";

        ColorDialog {
            title: "Background";
            value: Config.colors.button.background;

            onValueChanged: Config.colors.button.background = this.value;
        }

        ColorDialog {
            title: "Selected";
            value: Config.colors.button.selected;

            onValueChanged: Config.colors.button.selected = this.value;
        }
    }

    Subsection {
        title: "Dropdown";

        ColorDialog {
            title: "Background";
            value: Config.colors.dropdown.background;

            onValueChanged: Config.colors.dropdown.background = this.value;
        }

        ColorDialog {
            title: "Active";
            value: Config.colors.dropdown.active;

            onValueChanged: Config.colors.dropdown.active = this.value;
        }

        ColorDialog {
            title: "Inactive";
            value: Config.colors.dropdown.inactive;

            onValueChanged: Config.colors.dropdown.inactive = this.value;
        }
    }

    Subsection {
        title: "Workspaces";

        ColorDialog {
            title: "Active";
            value: Config.colors.workspaces.active;

            onValueChanged: Config.colors.workspaces.active = this.value;
        }

        ColorDialog {
            title: "Inactive";
            value: Config.colors.workspaces.inactive;

            onValueChanged: Config.colors.workspaces.inactive = this.value;
        }
    }
}
