import QtQuick
import qs.Common
import qs.Widgets

Loader {
    active: Config.options.general.settingsButton;
    sourceComponent: Component {
        SSButton {
            iconSource: "qs:@/qs/Icons/gear/gear.svg";

            onClicked: mouse => SettingsSignals.settingsButtonClicked(mouse);
        }
    }
}
