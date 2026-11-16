import QtQuick
import qs.Common

Behavior {
	id: root;

	property Item fadeTarget: targetProperty.object;
	property real duration: Config.options.appearance.animations.duration;

	SequentialAnimation {
		NumberAnimation {
			target: root.fadeTarget;
			property: "opacity";
			to: 0;
			duration: root.duration / 2;
		}

		PropertyAction {}

		NumberAnimation {
			target: root.fadeTarget;
			property: "opacity";
			to: 1;
			duration: root.duration / 2;
		}
	}
}
