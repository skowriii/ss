import QtQuick
import QtQuick.Controls

ScrollView {
    id: pageRoot;

    default property list<Item> options;

    padding: 10;

    Component.onCompleted: {
        let temporaryOptions = [];

        for (let i = 0; i < this.options.length; i++)
            this.options[i].parent = pageColumn;

        for (let i = 0; i < this.options.length; i++) {
            const component = Qt.createComponent("root:/Prefabs/Layout/SSHorizontalRule.qml");
            if (component.status === Component.Ready) {
                temporaryOptions.push(this.options[i]);

                if (i < this.options.length - 1) {
                    temporaryOptions.push(component.createObject(pageColumn, {
                        rounded: true,
                        width: parent.implicitWidth - (pageRoot.padding * 2),
                    }))
                }
            }
        }

        pageColumn.data = temporaryOptions;
    }

    Column {
        id: pageColumn;

        width: parent.width;
        spacing: 10;
    }
}
