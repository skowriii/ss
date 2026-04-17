import QtQuick
import qs.Common

Rectangle {
    readonly property int margin: 25;

    property Item lastItem;

    property bool rounded: false;

    anchors {
        top: lastItem?.bottom;
        topMargin: lastItem ? this.margin : 0;
    }

    implicitWidth: parent.width;
    implicitHeight: 10;
    color: Config.colors.general.secondaryBackgroundDarkened;
    radius: {
        if (Config.options.appearance.rounding.enabled) {
            if (this.rounded)
                return Config.options.appearance.rounding.cornerRadius;
        }

        return 0;
    }
}
