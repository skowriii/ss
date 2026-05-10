import QtQuick
import qs.Modules.Settings.Widgets
import qs.Common

Page {
    Subsection {
        TextInput {
            title: "Hide Timeout";
            tip: "Time after which the OSD will disappear.";
            value: Config.options.osd.hideTimeout;

            onValueChanged: Config.options.osd.hideTimeout = this.value;
        }
    }

    Subsection {
        title: "Volume";

        Dropdown {
            title: "Enabled";
            values: ["true", "false"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.osd.volume.enabled = true;
                else
                    Config.options.osd.volume.enabled = false;
            }

            Component.onCompleted: this.currentActivated = Config.options.osd.volume.enabled ? this.values[0]
                                                                                             : this.values[1];
        }

        Dropdown {
            title: "Style";
            values: ["full", "compact"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.osd.volume.style = this.values[0];
                else
                    Config.options.osd.volume.style = this.values[1];
            }

            Component.onCompleted: this.currentActivated = Config.options.osd.volume.style === "full" ? this.values[0]
                                                                                                      : this.values[1];
        }
    }
}
