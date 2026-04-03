import Quickshell
import QtQuick
import qs.Common
import qs.Common.Components

Scope {
    id: sectionManagerRoot;

    default property list<SectionButton> sectionButtons;

    property int currentSectionIndex: 0;

    function handleSelection(sectionName: string) {
        let newSectionIndex = -1;

        for (let i = 0; i < sectionButtons.length; i++) {
            if (sectionButtons[i].sectionName === sectionName) {
                newSectionIndex = i;

                break;
            }
        }

        sectionButtons[currentSectionIndex].color = Config.colors.button.background;
        sectionButtons[currentSectionIndex].selected = false;

        sectionButtons[newSectionIndex].color = Config.colors.button.selected;
        sectionButtons[newSectionIndex].selected = true;

        currentSectionIndex = newSectionIndex;
    }

    Component.onCompleted: {
        this.handleSelection(this.sectionButtons[this.currentSectionIndex].sectionName);

        for (const sectionButton of this.sectionButtons)
            sectionButton.sectionSelected.connect(handleSelection);
    }
}
