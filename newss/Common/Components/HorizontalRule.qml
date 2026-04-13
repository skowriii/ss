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
    color: Qt.darker(Config.colors.general.secondaryBackground, 1.25);
}
