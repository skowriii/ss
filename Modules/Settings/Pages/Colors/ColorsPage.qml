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
            title: "Inactive";
            value: Config.colors.general.inactive;

            onValueChanged: Config.colors.general.inactive = this.value;
        }

        ColorDialog {
            title: "Hovered";
            value: Config.colors.general.hovered;

            onValueChanged: Config.colors.general.hovered = this.value;
        }

        ColorDialog {
            title: "Text";
            value: Config.colors.general.text;

            onValueChanged: Config.colors.general.text = this.value;
        }
    }

    Subsection {
        title: "Text";

        ColorDialog {
            title: "Light";
            value: Config.colors.text.light;

            onValueChanged: Config.colors.text.light = this.value;
        }

        ColorDialog {
            title: "Dark";
            value: Config.colors.text.dark;

            onValueChanged: Config.colors.text.dark = this.value;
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
    }

    Subsection {
        title: "Button";

        ColorDialog {
            title: "Background";
            value: Config.colors.button.background;

            onValueChanged: Config.colors.button.background = this.value;
        }
    }

    Subsection {
        title: "Dropdown";

        ColorDialog {
            title: "Background";
            value: Config.colors.dropdown.background;

            onValueChanged: Config.colors.dropdown.background = this.value;
        }
    }

    Subsection {
        title: "Workspaces";

        ColorDialog {
            title: "Urgent";
            value: Config.colors.workspaces.urgent;

            onValueChanged: Config.colors.workspaces.urgent = this.value;
        }
    }

    Subsection {
        title: "Horizontal Rule";

        ColorDialog {
            title: "Background";
            value: Config.colors.horizontalRule.background;

            onValueChanged: Config.colors.horizontalRule.background = this.value;
        }
    }
}
