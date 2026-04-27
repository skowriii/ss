pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import QtQuick
import qs.Common

/* Palettes (light to dark)
 * #343348
 * #2b2a3c
 * #242331
 * #1a1924
 * #111118
 *
 * #9bc4cb
 * #78b0ba
 */

Singleton {
    property alias options: configJsonAdapter;
    property alias colors: colorsJsonAdapter;

    FileView {
        id: configFileView;

        path: FilePath.shellConfig;
        watchChanges: true;

        onFileChanged: this.reload();
        onAdapterUpdated: this.writeAdapter();
        onLoadFailed: error => {
            if (error === FileViewError.FileNotFound) {
                this.writeAdapter();
            }
        }

        JsonAdapter {
            id: configJsonAdapter;

            property JsonObject general: JsonObject {
                property JsonObject font: JsonObject {
                    property string family: "JetBrains Mono Nerd Font Propo";
                    property int hugeSize: 32;
                    property int bigSize: 24;
                    property int normalSize: 16;
                    property int smallSize: 12;
                }
                property int hoverDelay: 350;
            }

            property JsonObject appearance: JsonObject {
                property JsonObject rounding: JsonObject {
                    property bool enabled: true;
                    property real cornerRadius: 10;
                }
                property JsonObject animations: JsonObject {
                    property int duration: 150;
                }
            }

            property JsonObject statusBar: JsonObject {
                property string position: "top"; // "top" | "bottom"
                property int height: 50;
            }

            property JsonObject clock: JsonObject {
                property bool enabled: true;
                property bool showSeconds: false;
                property string customFormat: "";
            }

            property JsonObject workspaces: JsonObject {
                property bool enabled: true;
                property bool hideEmpty: false;
                property JsonObject identificators: JsonObject {
                    property bool permanent: true;
                    property string activationMethod: "hold"; // "hold" | "toggle"
                }
            }
        }
    }

    FileView {
        id: colorsFileView;

        path: FilePath.shellColorsConfig;
        watchChanges: true;

        onFileChanged: this.writeAdapter();
        onAdapterUpdated: this.writeAdapter();
        onLoadFailed: error => {
            if (error === FileViewError.FileNotFound) {
                this.writeAdapter();
            }
        }

        JsonAdapter {
            id: colorsJsonAdapter;

            property JsonObject general: JsonObject {
                property color foreground: "#e4eff1";
            }

            property JsonObject background: JsonObject {
                property color normal: "#111118";
                property color light: "#343348";
                property color dark: "#1a1924"
            }

            property JsonObject border: JsonObject {
                property color active: "#4e4c6b";
                property color inactive: "#2b2a3c";
            }

            property JsonObject button: JsonObject {
                property color background: "#151515";
                property color selected: "#171717";
                property color hovered: "#101010";
            }

            property JsonObject dropdown: JsonObject {
                property color background: "#1a1924";
                property color active: "#78b0ba";
                property color inactive: "#2b2a3c";
            }

            property JsonObject workspaces: JsonObject {
                property color active: "#2a2a2a";
                property color inactive: "#202020";
                property color hovered: "#262626";
            }
        }
    }
}
