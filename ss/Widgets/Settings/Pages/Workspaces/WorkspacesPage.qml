import QtQuick
import qs.Common.Components.Settings
import qs.Common

SettingsPage {
    SettingsSubsection {
        SettingsDropdown {
            title: "Enabled";
            values: ["true", "false"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.workspaces.enabled = true;
                else
                    Config.options.workspaces.enabled = false;
            }

            Component.onCompleted: this.currentActivated = Config.options.workspaces.enabled === true ? this.values[0]
                                                                                                      : this.values[1];
        }

        SettingsDropdown {
            title: "Hide Empty";
            values: ["true", "false"];
            tip: "Controls if indicators of workspaces with no active windows should be hidden."

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.workspaces.hideEmpty = true;
                else
                    Config.options.workspaces.hideEmpty = false;
            }

            Component.onCompleted: {
                if (Config.options.workspaces.hideEmpty)
                    this.currentActivated = this.values[0];
                else
                    this.currentActivated = this.values[1];
            }
        }
    }

    SettingsSubsection {
        title: "Identificators";

        SettingsDropdown {
            title: "Permanent";
            values: ["true", "false"];
            tip: `Controls whether IDs should be shown at all times. Disables "Activation Method" option`;

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.workspaces.identificators.permanent = true;
                else
                    Config.options.workspaces.identificators.permanent = false;
            }

            Component.onCompleted: {
                if (Config.options.workspaces.identificators.permanent)
                    this.currentActivated = this.values[0];
                else
                    this.currentActivated = this.values[1];
            }
        }

        SettingsDropdown {
            title: "Activation Method";
            tip: `What way should IDs be shown. Requires "Permanent" option to be disabled.`
            values: ["hold", "toggle"];

            onActivatedChanged: {
                if (this.activated === this.values[0])
                    Config.options.workspaces.identificators.activationMethod = "hold";
                else
                    Config.options.workspaces.identificators.activationMethod = "toggle";
            }

            Component.onCompleted: {
                if (Config.options.workspaces.identificators.activationMethod === "hold")
                    this.currentActivated = this.values[0];
                else
                    this.currentActivated = this.values[1];
            }
        }
    }
}
