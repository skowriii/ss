import QtQuick
import qs.Common.Components.StatusBar

Button {
    // text: "Settings";
    iconSource: "qs:@/qs/Icons/gear/gear.svg";

    onClicked: mouse => SettingsSignals.settingsButtonClicked(mouse);
}
