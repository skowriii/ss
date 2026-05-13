import QtQuick
import QtQuick.Controls
import QtQuick.VectorImage
import QtQuick.Effects
import qs.Common

Loader {
    id: toolTipRoot;

    property string information;

    width: Config.options.general.font.bigSize;
    height: this.width;
    active: this.information !== "";
    sourceComponent: Component {
        Item {
            anchors.fill: parent;

            VectorImage {
                id: indicator;

                anchors.fill: parent;

                source: "root:/Icons/information/information.svg";
                asynchronousShapes: true;
                preferredRendererType: VectorImage.CurveRenderer;

                ToolTip {
                    id: informationToolTip;

                    text: toolTipRoot.information;
                    delay: Config.options.general.hoverDelay;
                    visible: toolTipMouseArea.containsMouse;
                    background: Rectangle {
                        color: Config.colors.background.light;
                        radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius
                        : 0;
                        border {
                            width: 2;
                            color: Config.colors.border.active;
                        }
                    }
                    contentItem: Text {
                        font {
                            family: Config.options.general.font.family;
                            pixelSize: Config.options.general.font.normalSize;
                        }
                        text: informationToolTip.text;
                        color: Utilities.contrastTextColor(informationToolTip.background.color);
                    }
                }

                MouseArea {
                    id: toolTipMouseArea;

                    anchors.fill: parent;

                    hoverEnabled: true;
                    cursorShape: Qt.WhatsThisCursor;
                }
            }

            MultiEffect {
                anchors.fill: indicator;

                source: indicator;
                colorization: 1.0;
                colorizationColor: Utilities.contrastTextColor(informationToolTip.background.color);
            }
        }
    }
}
