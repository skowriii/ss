import QtQuick
import QtQuick.Controls

ScrollView {
    id: settingsPageRoot;

    default property list<Item> options;

    padding: 10;

    Component.onCompleted: {
        let temporaryOptions = [];

        for (let i = 0; i < this.options.length; i++)
            this.options[i].parent = settingsPageColumn;

        for (let i = 0; i < this.options.length; i++) {
            const component = Qt.createComponent("qs:@/qs/Common/Components/HorizontalRule.qml");
            if (component.status === Component.Ready) {
                temporaryOptions.push(this.options[i]);

                if (i < this.options.length - 1) {
                    temporaryOptions.push(component.createObject(settingsPageColumn, {
                        rounded: true,
                        width: parent.implicitWidth - (settingsPageRoot.padding * 2),
                    }))
                }
            }
        }

        settingsPageColumn.data = temporaryOptions;
    }

    Column {
        id: settingsPageColumn;

        width: parent.width;
        spacing: 10;
    }
}
