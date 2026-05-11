import QtQuick
import qs.Common

Behavior {
    id: root;

    property Item fadeTarget: targetProperty.object;

    SequentialAnimation {
        NumberAnimation {
            target: root.fadeTarget;
            property: "opacity";
            to: 0;
            duration: Config.options.appearance.animations.duration;
        }

        PropertyAction {}

        NumberAnimation {
            target: root.fadeTarget;
            property: "opacity";
            to: 1;
            duration: Config.options.appearance.animations.duration;
        }
    }
}
