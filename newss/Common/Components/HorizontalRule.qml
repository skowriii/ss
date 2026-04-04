import QtQuick
import qs.Common

Rectangle {
    required property Item lastItem;

    anchors {
        top: lastItem.bottom;
        topMargin: 25;
    }

    implicitWidth: parent.width;
    implicitHeight: 10;
    color: Qt.darker(Config.colors.general.secondaryBackground, 1.25);
}
