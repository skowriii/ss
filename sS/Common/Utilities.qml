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

    function changeBatteryIcon(): string {
        var charging = UPower.displayDevice.state === UPowerDeviceState.Charging ? "charging" : "discharging";
        var percentage = parseInt(UPower.displayDevice.percentage * 100)

        if (UPower.displayDevice.state === UPowerDeviceState.FullyCharged)
            return "root:/icons/battery/discharging/battery_full.svg";
        else if (UPower.displayDevice.state === UPowerDeviceState.Empty)
            return `root:/icons/battery/${charging}/battery_empty.svg`;
        else if (UPower.displayDevice.state === UPowerDeviceState.Unknown)
            return "root:/icons/battery/battery_unknown.svg";

        if (percentage <= 100 && percentage > 75)
            return `root:/icons/battery/${charging}/battery_full.svg`;
        else if (percentage <= 75 && percentage > 50)
            return `root:/icons/battery/${charging}/battery_three_quarters.svg`;
        else if (percentage <= 50 && percentage > 25)
            return `root:/icons/battery/${charging}/battery_half.svg`;
        else if (percentage <= 25 && percentage > 0)
            return `root:/icons/battery/${charging}/battery_quarter.svg`;
    }

    function changeBrightnessIcon(currentBrightness: int): string {
        if (currentBrightness <= 100 && currentBrightness > 66)
            return "root:/icons/brightness/brightness_full.svg";
        else if (currentBrightness <= 66 && currentBrightness > 33)
            return "root:/icons/brightness/brightness_half.svg";
        else if (currentBrightness <= 33 && currentBrightness > 1)
            return "root:/icons/brightness/brightness_low.svg";
        else
            return "root:/icons/brightness/brightness_none.svg";
    }
}
