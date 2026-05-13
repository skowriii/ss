import Quickshell
import QtQuick
import qs.Common

Column {
    id: subsectionRoot;

    property string title;

    width: parent?.width;
    spacing: 5;

    Text {
        font {
            family: Config.options.general.font.family;
            pixelSize: Config.options.general.font.hugeSize;
        }

        text: subsectionRoot.title;
        color: Utilities.contrastTextColor(Config.colors.background.normal);
        leftPadding: 10;
        bottomPadding: 15;
        visible: subsectionRoot.title !== "";
    }
}
