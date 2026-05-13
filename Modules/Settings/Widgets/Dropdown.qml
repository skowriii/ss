import QtQuick
import qs.Common
import qs.Prefabs.Components

Item {
    id: dropdownRoot;

    required property string title;

    required property list<string> values;

    property string activated;
    property string currentActivated: values[0];

    property alias tip: toolTip.information;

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

        text: dropdownRoot.title;
        color: Utilities.contrastTextColor(Config.colors.background.normal);
    }

    SSToolTip {
        id: toolTip;

        anchors {
            left: titleText.right;
            verticalCenter: titleText.verticalCenter;
            leftMargin: 10;
        }
    }

    SSDropdown {
        id: dropdown;

        anchors.right: parent.right;

        model: dropdownRoot.values;
        currentValue: dropdownRoot.currentActivated;

        onActivated: index => {
            dropdownRoot.activated = this.model[index];
        }
    }
}
