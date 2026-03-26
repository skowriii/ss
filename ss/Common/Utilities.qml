pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower
import QtQuick
import qs

Singleton {
    function isMouseColliding(mouseArea: MouseArea, item: Item): bool {
        return mouseArea.mouseX > item.x + item.width
            || mouseArea.mouseX < item.x
            || mouseArea.mouseY > item.y + item.height
            || mouseArea.mouseY < item.y;
    }

    function getLongestText(textObjects: list<Text>): Text {
        let longestObject = null;
        let longestLength = 0;

        let currentLength = 0;

        for (const textObject of textObjects) {
            currentLength = textObject.text.length;

            if (currentLength > longestLength) {
                longestObject = textObject;
                longestLength = currentLength;
            }
        }

        return longestObject;
    }

    function checkStatusBarAtTop(): bool {
        return Config.statusBarPosition === "top" || Config.statusBarPosition === "" ? true : false;
    }

    function checkStatusBarAtBottom(): bool {
        return Config.statusBarPosition === "bottom" ? true : false;
    }

    function changeVolumeIcon(): string {
        const audio = Pipewire.defaultAudioSink?.audio;
        const volume = parseInt(audio?.volume * 100);

        if (audio?.muted)
            return "root:/icons/volume/volume_muted.svg";
        else {
            if (volume <= 100 && volume > 75)
                return "root:/icons/volume/volume_high.svg"
            else if (volume <= 75 && volume > 50)
                return "root:/icons/volume/volume_medium.svg";
            else if (volume <= 50 && volume > 25)
                return "root:/icons/volume/volume_low.svg";
            else
                return "root:/icons/volume/volume_zero.svg";
        }
    }
}
