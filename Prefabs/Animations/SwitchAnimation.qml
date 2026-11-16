import QtQuick
import qs.Common

SequentialAnimation {
	id: root;

	property Item fromTarget: Item {};
	property Item toTarget: Item {};
	property var script;

	OpacityAnimator {
		target: root.fromTarget;
		from: root.fromTarget.opacity;
		to: 0;
		duration: Config.options.appearance.animations.duration;
	}

	PropertyAction {
		target: root.fromTarget;
		property: "visible";
		value: false;
	}

	ScriptAction {
		script: {
			if (typeof root.script === "function") {
				root.script();
			}
		}
	}

	PropertyAction {
		target: root.toTarget;
		property: "visible";
		value: true;
	}

	OpacityAnimator {
		target: root.toTarget;
		from: root.toTarget.opacity;
		to: 1;
		duration: Config.options.appearance.animations.duration;
	}
}
