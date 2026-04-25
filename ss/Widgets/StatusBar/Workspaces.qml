import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.Common

Loader {
    id: workspacesRoot;

    readonly property HyprlandMonitor monitor: Hyprland.monitorFor(this.screen);

    readonly property int baseIndex: this.monitor.id * 10 + 1;

    required property ShellScreen screen;

    signal workspaceAdded(workspace: HyprlandWorkspace);

    anchors.leftMargin: 10;

    active: Config.options.workspaces.enabled;
    sourceComponent: Component {
        Row {
            anchors.centerIn: parent;

            height: Config.options.statusBar.height;
            spacing: 5;
            move: Transition {
                PropertyAnimation {
                    property: "x";
                    duration: Config.options.appearance.animations.duration;
                }
            }

            Repeater {
                id: workspacesRepeater;

                model: 10;

                Rectangle {
                    id: workspaceIndicatorContainer;

                    required property int index;

                    property HyprlandWorkspace workspace: null;

                    property bool active: this.workspace?.active ?? false;
                    property bool exists: this.workspace != null;

                    anchors.verticalCenter: parent.verticalCenter;

                    width: 30;
                    height: this.width;
                    color: Config.colors.general.background;
                    visible: {
                        if (Config.options.workspaces.hideEmpty) {
                            if (this.exists)
                                return true;
                            else
                                return false;
                        } else
                            return true;
                    }

                    onExistsChanged: {
                        if (Config.options.workspaces.hideEmpty) {
                            if (this.exists) {
                                fadeIndicatorOut.stop();

                                fadeIndicatorIn.start();
                            }
                            else {
                                fadeIndicatorIn.stop();

                                fadeIndicatorOut.start();
                            }
                        }
                    }

                    Connections {
                        target: workspacesRoot;

                        function onWorkspaceAdded(workspace: HyprlandWorkspace) {
                            if (workspace.id === workspacesRoot.baseIndex
                                               + workspaceIndicatorContainer.index)
                                workspaceIndicatorContainer.workspace = workspace;
                        }
                    }

                    Connections {
                        target: Hyprland;

                        function onFocusedWorkspaceChanged() {
                            if (Hyprland.focusedWorkspace?.id === workspacesRoot.baseIndex
                                                                + workspaceIndicatorContainer.index)
                                workspaceIndicator.color = "#2a2a2a";
                            else
                                workspaceIndicator.color = "#202020";
                        }
                    }

                    OpacityAnimator {
                        id: fadeIndicatorIn;

                        target: workspaceIndicatorContainer;
                        from: 0;
                        to: 1;
                        duration: Config.options.appearance.animations.duration;

                        onStarted: target.visible = true;
                    }

                    OpacityAnimator {
                        id: fadeIndicatorOut;

                        target: workspaceIndicatorContainer;
                        from: 1;
                        to: 0;
                        duration: Config.options.appearance.animations.duration;

                        onFinished: {
                            if (!workspaceIndicatorContainer.exists)
                                target.visible = false;
                        }
                    }

                    Rectangle {
                        id: workspaceIndicator;

                        anchors.centerIn: parent;

                        width: {
                            if (workspaceIndicatorContainer.active)
                                return workspaceIndicatorContainer.width
                            else if (identificators.visible)
                                return 25;
                            else
                                return 20;
                        }
                        height: this.width;
                        radius: this.width / 2;
                        color: workspaceIndicatorContainer.active ? "#2a2a2a" : "#202020";

                        Behavior on width {
                            NumberAnimation { duration: Config.options.appearance.animations.duration; }
                        }

                        Behavior on color {
                            ColorAnimation { duration: Config.options.appearance.animations.duration; }
                        }

                        MouseArea {
                            anchors.fill: parent;

                            hoverEnabled: true;
                            cursorShape: Qt.PointingHandCursor;

                            onClicked: {
                                if (!workspaceIndicatorContainer.active)
                                    workspaceIndicatorContainer.workspace?.activate();
                            }
                            onEntered: {
                                if (!workspaceIndicatorContainer.active)
                                    workspaceIndicator.color = "#262626";
                            }
                            onExited: {
                                if (!workspaceIndicatorContainer.active)
                                    workspaceIndicator.color = "#202020";
                            }
                        }

                        Text {
                            id: identificators;

                            anchors.centerIn: parent;

                            font {
                                family: Config.options.general.font.family;
                                pixelSize: workspaceIndicatorContainer.active ? Config.options.general.font.bigSize
                                                                              : Config.options.general.font.normalSize;
                            }

                            text: {
                                if (Config.options.workspaces.hideEmpty)
                                    return workspaceIndicatorContainer.workspace?.id ?? "";
                                else
                                    return workspacesRoot.baseIndex + workspaceIndicatorContainer.index;
                            }
                            color: Config.colors.general.foreground;
                            visible: Config.options.workspaces.identificators.permanent || opacity > 0;
                            opacity: Config.options.workspaces.identificators.permanent ? 1 : 0;

                            Behavior on font.pixelSize {
                                NumberAnimation { duration: Config.options.appearance.animations.duration; }
                            }

                            Behavior on opacity {
                                NumberAnimation { duration: Config.options.appearance.animations.duration; }
                            }

                            Connections {
                                target: Config.options.workspaces.identificators;

                                function onPermanentChanged() {
                                    if (target.permanent)
                                        identificators.opacity = 1;
                                    else
                                        identificators.opacity = 0;
                                }

                                function onActivationMethodChanged() {
                                    if (!target.permanent)
                                        identificators.opacity = 0;
                                }
                            }

                            GlobalShortcut {
                                name: "showIDs";
                                description: "Show workspace IDs inside indicators."
                                appid: "ss";

                                onPressed: {
                                    if (!Config.options.workspaces.identificators.permanent) {
                                        if (Config.options.workspaces.identificators.activationMethod === "hold")
                                            identificators.opacity = 1;
                                        else if (Config.options.workspaces.identificators.activationMethod
                                            === "toggle") {
                                                if (identificators.visible)
                                                    identificators.opacity = 0;
                                                else
                                                    identificators.opacity = 1;
                                        }
                                    }
                                }
                                onReleased: {
                                    if (!Config.options.workspaces.identificators.permanent) {
                                        if (Config.options.workspaces.identificators.activationMethod === "hold")
                                            identificators.opacity = 0;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Component.onCompleted: {
        Hyprland.workspaces.values.forEach(workspace => {
            this.workspaceAdded(workspace);
        });
    }

    Connections {
        target: Hyprland.workspaces;

        function onObjectInsertedPost(workspace: HyprlandWorkspace) {
            workspacesRoot.workspaceAdded(workspace);
        }
    }
}
