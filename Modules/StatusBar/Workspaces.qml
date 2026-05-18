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

                    width: Config.options.statusBar.height * 0.6;
                    height: this.width;
                    color: Config.colors.background.normal;
                    visible: {
                        if (Config.options.workspaces.hideEmpty)
                            return this.exists || this.opacity > 0;
                        else
                            return true;
                    }
                    opacity: {
                        if (Config.options.workspaces.hideEmpty)
                            return this.exists ? 1 : 0;
                        else
                            return 1;
                    }

                    Behavior on opacity {
                        OpacityAnimator { duration: Config.options.appearance.animations.duration; }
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
                                workspaceIndicator.color = Config.colors.general.foreground;
                            else {
                                if (workspaceIndicatorContainer.workspace?.urgent)
                                    workspaceIndicator.color = Config.colors.workspaces.urgent;
                                else
                                    workspaceIndicator.color = Config.colors.general.inactive;
                            }
                        }

                        function onRawEvent(event: HyprlandEvent) {
                            if (event.name === "urgent") {
                                if (workspaceIndicatorContainer.workspace?.urgent)
                                    workspaceIndicator.color = Config.colors.workspaces.urgent;
                            }
                        }
                    }

                    Rectangle {
                        id: workspaceIndicator;

                        anchors.centerIn: parent;

                        width: {
                            if (workspaceIndicatorContainer.active)
                                return workspaceIndicatorContainer.width;
                            else if (identificators.visible)
                                return Config.options.statusBar.height * 0.5;
                            else
                                return Config.options.statusBar.height * 0.4;
                        }
                        height: this.width;
                        radius: Config.options.appearance.rounding.enabled ? this.width / 2 : 0;
                        color: workspaceIndicatorContainer.active ? Config.colors.general.foreground
                                                                  : Config.colors.general.inactive;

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
                                    Hyprland.dispatch(`hl.dsp.focus({ workspace = "${workspacesRoot.baseIndex +
                                                      workspaceIndicatorContainer.index}" })`);
                            }
                            onEntered: {
                                if (!workspaceIndicatorContainer.active) {
                                    if (workspaceIndicatorContainer.workspace?.urgent)
                                        workspaceIndicator.color = Qt.darker(Config.colors.workspaces.urgent, 1.5);
                                    else
                                        workspaceIndicator.color = Config.colors.general.hovered;
                                }
                            }
                            onExited: {
                                if (!workspaceIndicatorContainer.active) {
                                    if (workspaceIndicatorContainer.workspace?.urgent)
                                        workspaceIndicator.color = Config.colors.workspaces.urgent;
                                    else
                                        workspaceIndicator.color = Config.colors.general.inactive;
                                }
                            }
                        }

                        Text {
                            id: identificators;

                            anchors.centerIn: parent;

                            font {
                                family: Config.options.general.font.family;
                                pixelSize: workspaceIndicatorContainer.active ? Config.options.statusBar.height * 0.5
                                                                              : Config.options.statusBar.height * 0.4;
                            }

                            text: {
                                if (Config.options.workspaces.hideEmpty)
                                    return workspaceIndicatorContainer.workspace?.id ?? "";
                                else
                                    return workspacesRoot.baseIndex + workspaceIndicatorContainer.index;
                            }
                            color: Utilities.contrastTextColor(workspaceIndicator.color);
                            visible: Config.options.workspaces.identificators.permanent || opacity > 0;
                            opacity: Config.options.workspaces.identificators.permanent ? 1 : 0;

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

                            Behavior on font.pixelSize {
                                NumberAnimation { duration: Config.options.appearance.animations.duration; }
                            }

                            Behavior on opacity {
                                OpacityAnimator { duration: Config.options.appearance.animations.duration; }
                            }

                            Behavior on color {
                                ColorAnimation { duration: Config.options.appearance.animations.duration; }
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

    onLoaded: {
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
