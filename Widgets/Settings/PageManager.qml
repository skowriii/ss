import Quickshell
import QtQuick
import qs.Common
import qs.Common.Components.Settings

Scope {
    id: sectionManagerRoot;

    default property list<SettingsPageButton> buttons;

    property int currentIndex: 0;

    property string current;

    function handleSelection(name: string) {
        let newIndex = -1;

        for (let i = 0; i < buttons.length; i++) {
            if (buttons[i].name === name) {
                newIndex = i;

                break;
            }
        }

        buttons[currentIndex].color = Config.colors.button.background;
        buttons[currentIndex].selected = false;

        buttons[newIndex].color = Config.colors.button.selected;
        buttons[newIndex].selected = true;

        const nameNoWhitespace = buttons[newIndex].name.replace(/\s/g, "");
        current = `qs:@/qs/Widgets/Settings/Pages/${nameNoWhitespace}/${nameNoWhitespace}Page.qml`;

        currentIndex = newIndex;
    }

    Component.onCompleted: {
        this.handleSelection(this.buttons[this.currentIndex].name);

        for (const button of this.buttons)
            button.pageSelected.connect(this.handleSelection);
    }
}
