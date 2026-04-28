import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import qs.Common
import qs.Common.Components

Item {
    id: settingsDropdownRoot;

    required property string title;

    required property list<string> values;

    property string activated;
    property string currentActivated: values[0];

    property alias tip: infoBox.information;

    width: parent.width;
    height: childrenRect.height;

    Text {
        id: titleText;

        anchors {
            left: parent.left;
            verticalCenter: dropdown.verticalCenter;
        }

        font {
            family: Config.options.general.font.family;
            pixelSize: Config.options.general.font.bigSize;
        }

        text: settingsDropdownRoot.title;
        color: Config.colors.general.foreground;
    }

    InfoBox {
        id: infoBox;

        anchors {
            left: titleText.right;
            verticalCenter: titleText.verticalCenter;
            leftMargin: 10;
        }
    }

    Dropdown {
        id: dropdown;

        anchors.right: parent.right;

        model: settingsDropdownRoot.values;
        currentValue: settingsDropdownRoot.currentActivated;

        onActivated: index => {
            settingsDropdownRoot.activated = this.model[index];
        }
    }
}
