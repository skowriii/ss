import Quickshell
import QtQuick
import qs.Common

Column {
    id: settingsSubsectionRoot;

    property string title;

    width: parent?.width;
    spacing: 5;

    Text {
        font {
            family: Config.options.general.font.family;
            pixelSize: Config.options.general.font.hugeSize;
        }

        text: settingsSubsectionRoot.title;
        color: Config.colors.general.foreground;
        leftPadding: 10;
        bottomPadding: 15;
        visible: settingsSubsectionRoot.title !== "";
    }
}
