import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Controls
import qs
import qs.Common

Scope {
    id: root;

    property bool open: false;
    property int monitorWidth: Hyprland.focusedMonitor?.width;
    property int minimumPowerMenuWidth: powerMenuRow.width + (Config.widgetLeftRightPadding * 2);
    default property list<PowerCommand> buttons;

    signal toggle();

    function move(direction: string, index: int, items: list<Item>): int {
        if (direction === "left")
            index = index > 0 ? index - 1 : 0;
        else if (direction === "right")
            index = index < items.length - 1 ? index + 1 : items.length - 1;
        else
            throw `invalid direction "${direction}"`;

        for (const itemID in items) {
            if (index === itemID)
                items[itemID].focusButton();
            else
                items[itemID].unfocusButton();
        }

        return index;
    }

    function click(index: int, items: list<Item>): void {
        for (const itemID in items) {
            if (index === itemID)
                items[itemID].clickButton();
        }
    }

    onToggle: {
        if (this.open) {
            goodbyeText.opacity = 0;
            uptimeText.opacity = 0;
            powerMenuRow.opacity = 0;

            animatePowerMenuToOff.start();

            this.open = false;
        }
        else {
            powerMenuWindow.currentFocused = -1;
            powerMenuWindow.confirmationFocused = -1;

            uptimeText.running = true;

            powerMenuWindow.visible = true;

            powerMenuBackground.opacity = 1;
            goodbyeText.opacity = 1;
            uptimeText.opacity = 1;
            powerMenuRow.opacity = 1;

            powerMenu.y = Utilities.checkStatusBarAtBottom()
                        ? Hyprland.focusedMonitor.height - powerMenu.implicitHeight
                        : 0;

            this.open = true;
        }
    }

    PanelWindow {
        id: powerMenuWindow;

        property int currentFocused: -1;
        property int confirmationFocused: -1;

        anchors {
            top: true;
            bottom: true;
            left: true;
            right: true;
        }

        color: "transparent";
        visible: false;
        exclusionMode: ExclusionMode.Ignore;
        WlrLayershell.layer: WlrLayer.Overlay;
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive;
        contentItem {
            focus: true;
            Keys.onPressed: event => {
                if (event.key === Qt.Key_Escape) {
                    if (powerMenu.visible)
                        root.toggle();
                    else if (confirmationPopup.visible) {
                        confirmationPopup.hide();
                        powerMenuRow.children[this.currentFocused].focusButton();
                    }
                }
                else if (event.key === Qt.Key_Left) {
                    if (powerMenu.visible)
                        this.currentFocused = root.move("left", this.currentFocused, powerMenuRow.children);
                    else if (confirmationPopup.visible)
                        this.confirmationFocused = root.move("left", this.confirmationFocused, confirmationPopupRow.children);
                }
                else if (event.key === Qt.Key_Right) {
                    if (powerMenu.visible)
                        this.currentFocused = root.move("right", this.currentFocused, powerMenuRow.children);
                    else if (confirmationPopup.visible)
                        this.confirmationFocused = root.move("right", this.confirmationFocused, confirmationPopupRow.children);
                }
                else if (event.key === Qt.Key_Return) {
                    if (powerMenu.visible)
                        root.click(this.currentFocused, powerMenuRow.children);
                    else if (confirmationPopup.visible)
                        root.click(this.confirmationFocused, confirmationPopupRow.children);
                }
            }
        }

        ParallelAnimation {
            id: animatePowerMenuToOff;

            OpacityAnimator {
                id: animatePowerMenuBackgroundOpacity;

                target: powerMenuBackground;
                from: 1;
                to: 0;
                duration: Config.animationDuration;
            }

            PropertyAnimation {
                id: animatePowerMenuY;

                target: powerMenu;
                property: "y";
                from: Utilities.checkStatusBarAtBottom()
                    ? Hyprland.focusedMonitor.height - powerMenu.implicitHeight
                    : 0;
                to: Utilities.checkStatusBarAtBottom()
                  ? Hyprland.focusedMonitor.height
                  : -powerMenu.implicitHeight;

                duration: Config.animationDuration;
                easing.type: Config.animationEasingType;
            }

            onStarted: {
                powerMenu.visible = true;
                powerMenu.opacity = 1;
            }
            onFinished: {
                powerMenuWindow.visible = false;
            }
        }

        MouseArea {
            anchors.fill: parent;

            onClicked: {
                if (Utilities.isMouseColliding(this, powerMenu)) {
                    if (root.open)
                        root.toggle();
                }
            }
        }

        Rectangle {
            id: powerMenuBackground;

            anchors.fill: parent;

            color: "#aa000000";
            opacity: 0;

            Behavior on opacity {
                OpacityAnimator { duration: Config.animationDuration; }
            }
        }

        Rectangle {
            id: powerMenu

            anchors.horizontalCenter: parent.horizontalCenter;

            implicitWidth: root.monitorWidth / 3 >= root.minimumPowerMenuWidth ? root.monitorWidth / 3
                                                                               : root.minimumPowerMenuWidth;
            implicitHeight: 200;
            color: Config.colors.background;
            topLeftRadius: Utilities.checkStatusBarAtTop() ? 0 : Config.widgetBorderRadius;
            topRightRadius: Utilities.checkStatusBarAtTop() ? 0 : Config.widgetBorderRadius;
            bottomLeftRadius: Utilities.checkStatusBarAtBottom() ? 0 : Config.widgetBorderRadius;
            bottomRightRadius: Utilities.checkStatusBarAtBottom() ? 0 : Config.widgetBorderRadius;
            y: Utilities.checkStatusBarAtBottom() ? Hyprland.focusedMonitor.height : -this.implicitHeight;

            Behavior on y {
                NumberAnimation {
                    duration: Config.animationDuration;
                    easing.type: Config.animationEasingType;
                }
            }

            Timer {
                id: delayPowerMenuVisibilityOff;

                interval: Config.animationDuration;

                onTriggered: {
                    powerMenu.visible = false;
                }
            }

            ProcessText {
                id: goodbyeText;

                processCommand: "whoami";

                anchors.horizontalCenter: parent.horizontalCenter;

                text: "Goodbye, ";
                font.pixelSize: 36;

                stdout: StdioCollector {
                    onStreamFinished: goodbyeText.text += this.text;
                }
            }

            ProcessText {
                id: uptimeText;

                processCommand: "uptime -p";

                anchors.horizontalCenter: parent.horizontalCenter;

                y: parent.height - 45;
                font.pixelSize: Config.fontSize;
                color: Config.colors.foreground;

                stdout: StdioCollector {
                    onStreamFinished: uptimeText.text = this.text;
                }
            }

            Row {
                id: powerMenuRow;

                anchors.centerIn: parent;

                spacing: Config.rowSpacing;

                Behavior on opacity {
                    OpacityAnimator { duration: Config.animationDuration; }
                }

                BigButton {
                    id: backButton;

                    function clickButton(): void {
                        this.unfocusButton();

                        root.toggle();
                    }

                    backgroundColor: Config.colors.secondaryForeground;
                    hoverBackgroundColor: Config.colors.hoverSecondaryForeground;

                    icon.source: "root:/icons/decision/cancel.svg";
                    icon.color: Config.colors.foreground;

                    mouseArea {
                        onClicked: {
                            backButton.clickButton();
                        }
                    }
                }

                Instantiator {
                    model: root.buttons;

                    Loader {
                        id: powerButtonLoader;

                        required property Item modelData;

                        active: this.modelData.processCommand === "" ? false : true;

                        sourceComponent: BigButton {
                            id: powerButton;

                            property Item modelData: powerButtonLoader.modelData;

                            function clickButton(): void {
                                this.modelData.confirmationState = true;

                                if (!this.modelData.askForConfirmation) {
                                    this.modelData.execute();

                                    powerButton.unfocusButton();

                                    root.toggle();
                                }
                                else
                                    confirmationPopup.show();
                            }

                            parent: powerMenuRow;

                            icon.name: this.modelData.iconName;
                            icon.source: this.modelData.iconSource;
                            icon.color: Config.colors.foreground;

                            mouseArea {
                                onClicked: {
                                    powerButton.clickButton();
                                }
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            id: confirmationPopup;

            function show(): void {
                confirmationPopup.visible = true;
                confirmationPopup.opacity = 1;

                delayPowerMenuVisibilityOff.start();
            }

            function hide(): void {
                powerMenu.visible = true;
                powerMenu.opacity = 1;

                animateConfirmationPopupOpacity.start();
            }

            anchors.fill: powerMenu;

            color: Config.colors.background;
            topLeftRadius: Utilities.checkStatusBarAtTop() ? 0 : Config.widgetBorderRadius;
            topRightRadius: Utilities.checkStatusBarAtTop() ? 0 : Config.widgetBorderRadius;
            bottomLeftRadius: Utilities.checkStatusBarAtBottom() ? 0 : Config.widgetBorderRadius;
            bottomRightRadius: Utilities.checkStatusBarAtBottom() ? 0 : Config.widgetBorderRadius;
            opacity: 0;
            visible: false;

            Behavior on opacity {
                OpacityAnimator { duration: Config.animationDuration; }
            }

            OpacityAnimator {
                id: animateConfirmationPopupOpacity;

                target: confirmationPopup;
                from: 1;
                to: 0;
                duration: Config.animationDuration;

                onFinished: {
                    confirmationPopup.visible = false;
                }
            }

            Text {
                id: confirmationPopupText;

                anchors.horizontalCenter: parent.horizontalCenter;

                font.pixelSize: 36;
                text: "Are you sure?";
                color: Config.colors.foreground;
            }

            Row {
                id: confirmationPopupRow;

                anchors.verticalCenter: parent.verticalCenter;
                anchors.horizontalCenter: parent.horizontalCenter;
                spacing: Config.rowSpacing;

                BigButton {
                    id: okButton;

                    function clickButton(): void {
                        for (const buttonID in root.buttons) {
                            if (root.buttons[buttonID].confirmationState)
                                root.buttons[buttonID].execute();
                        }

                        this.unfocusButton();
                        powerMenuWindow.confirmationFocused = -1;

                        if (powerMenuWindow.currentFocused > -1)
                            powerMenuRow.children[powerMenuWindow.currentFocused].unfocusButton();

                        root.toggle();
                        animateConfirmationPopupOpacity.start();
                    }

                    icon.source: "root:/icons/decision/accept.svg";
                    icon.color: Config.colors.foreground;

                    mouseArea {
                        onClicked: {
                            okButton.clickButton();
                        }
                    }
                }
                BigButton {
                    id: closeButton;

                    function clickButton(): void {
                        for (const buttonID in root.buttons)
                            root.buttons[buttonID].confirmationState = false;

                        this.unfocusButton();
                        powerMenuWindow.confirmationFocused = -1;

                        if (powerMenuWindow.currentFocused > -1)
                            powerMenuRow.children[powerMenuWindow.currentFocused].focusButton();

                        confirmationPopup.hide();
                    }

                    icon.source: "root:/icons/decision/cancel.svg";
                    icon.color: Config.colors.foreground;

                    mouseArea {
                        onClicked: {
                            closeButton.clickButton();
                        }
                    }
                }
            }
        }
    }
}
