import QtQuick
import qs.Widgets

SSButton {
    iconSource: "qs:@/qs/Icons/gear/gear.svg";

    onClicked: mouse => SettingsSignals.settingsButtonClicked(mouse);
}
