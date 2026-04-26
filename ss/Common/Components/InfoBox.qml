import QtQuick
import QtQuick.Controls
import QtQuick.VectorImage
import QtQuick.Effects
import qs.Common

Loader {
    id: infoBoxRoot;

    property string information;

    width: Config.options.general.font.bigSize;
    height: this.width;
    active: this.information !== "";
    sourceComponent: Component {
        VectorImage {
            id: indicator;

            anchors.fill: parent;

            source: "qs:@/qs/Icons/information/information.svg";
            asynchronousShapes: true;
            preferredRendererType: VectorImage.CurveRenderer;

            MultiEffect {
                anchors.fill: parent;

                source: indicator;
                colorization: 1.0;
                colorizationColor: Config.colors.general.foreground;
            }

            ToolTip {
                id: informationToolTip;

                text: infoBoxRoot.information;
                delay: Config.options.general.hoverDelay;
                visible: infoBoxMouseArea.containsMouse;
                background: Rectangle {
                    color: Config.colors.general.secondaryBackground;
                    radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius
                                                                       : 0;
                    border {
                        width: 2;
                        color: Config.colors.general.borderActive;
                    }
                }
                contentItem: Text {
                    font {
                        family: Config.options.general.font.family;
                        pixelSize: Config.options.general.font.normalSize;
                    }
                    text: informationToolTip.text;
                    color: Config.colors.general.foreground;
                }
            }

            MouseArea {
                id: infoBoxMouseArea;

                anchors.fill: parent;

                hoverEnabled: true;
                cursorShape: Qt.WhatsThisCursor;
            }
        }
    }
}
