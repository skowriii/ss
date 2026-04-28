import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import qs

ClippingRectangle {
    id: workspaces;

    readonly property HyprlandWorkspace activeWorkspace: Hyprland.focusedWorkspace;

    function clickText(): void {
        for (const workspaceID in workspacesRow.children) {
            if (workspacesRow.children[workspaceID].modelData?.name != this.activeWorkspace?.name)
                workspacesRow.children[workspaceID].color = Config.colors.foreground;
            else
                workspacesRow.children[workspaceID].color = Config.colors.secondaryForeground;
        }
    }

    anchors.verticalCenter: parent.verticalCenter;

    implicitWidth: workspacesRow.implicitWidth;
    implicitHeight: workspacesRow.implicitHeight;
    color: Config.colors.secondaryBackground;
    radius: Config.widgetBorderRadius;
    x: Config.statusBarSpaceFromEdge;

    Behavior on implicitWidth {
        NumberAnimation {
            duration: Config.animationDuration;
            easing.type: Config.animationEasingType;
        }
    }

    Connections {
        target: Hyprland;
        function onFocusedWorkspaceChanged() {
            workspaces.clickText();
        }
    }

    Row {
        id: workspacesRow;

        anchors.verticalCenter: parent.verticalCenter;

        spacing: Config.workspacesRowSpacing;
        topPadding: Config.widgetTopBottomPadding;
        bottomPadding: Config.widgetTopBottomPadding;
        leftPadding: Config.widgetLeftRightPadding;
        rightPadding: Config.widgetLeftRightPadding;

        Instantiator {
            model: Hyprland.workspaces.values;

            Text {
                id: workspace;

                required property QtObject modelData;

                function inActiveWorkspace(): bool {
                    return this.modelData?.name === workspaces.activeWorkspace?.name ? true : false;
                }

                function getWorkspaceColor(): string {
                    if (this.inActiveWorkspace())
                        return Config.colors.secondaryForeground;
                    else
                        return Config.colors.foreground;
                }

                function focusText(): void {
                    if (!this.inActiveWorkspace())
                        this.color = Config.colors.hoverForeground;
                }

                function unfocusText(): void {
                    if (!this.inActiveWorkspace())
                        this.color = Config.colors.foreground;
                    else
                        this.color = Config.colors.secondaryForeground;
                }

                parent: workspacesRow;
                text: this.modelData?.name;
                font.pixelSize: Config.fontSize;
                color: this.getWorkspaceColor();

                Behavior on color {
                    ColorAnimation { duration: Config.animationDuration; }
                }

                OpacityAnimator on opacity {
                    from: 0;
                    to: 1;
                    duration: Config.animationDuration;
                }

                MouseArea {
                    anchors.fill: workspace;
                    acceptedButtons: Qt.LeftButton;
                    cursorShape: Qt.PointingHandCursor;
                    hoverEnabled: true;

                    onEntered: {
                        workspace.focusText();
                    }
                    onExited: {
                        workspace.unfocusText();
                    }
                    onClicked: {
                        if (!workspace.inActiveWorkspace()) {
                            Hyprland.dispatch(`workspace ${workspace.modelData?.name}`);
                        }

                        workspaces.clickText();
                    }
                }
            }
        }
    }
}
