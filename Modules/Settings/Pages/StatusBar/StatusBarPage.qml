import QtQuick
import qs.Common
import qs.Modules.Settings.Widgets

Page {
    Subsection {
        Dropdown {
            title: "Position";
            values: ["top", "bottom"];

            onActivatedChanged: Config.options.statusBar.position = this.activated;

            Component.onCompleted: {
                this.currentActivated = Config.options.statusBar.position;
            }
        }

        TextInput {
            title: "Height";
            value: Config.options.statusBar.height;

            onValueChanged: Config.options.statusBar.height = this.value;
        }
    }
}
