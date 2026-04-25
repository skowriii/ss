import QtQuick
import QtQuick.Controls
import qs.Common

ComboBox {
    id: dropdownRoot;

    readonly property real heightMultiplier: 2.75;

    font {
        family: Config.options.general.font.family;
        pixelSize: Config.options.general.font.normalSize;
        capitalization: Font.Capitalize;
    }

    width: 500;
    height: font.pixelSize * this.heightMultiplier;
    padding: 10;
    indicator: Canvas {
        id: canvas;

        x: dropdownRoot.width - this.width - dropdownRoot.rightPadding;
        y: dropdownRoot.topPadding + (dropdownRoot.availableHeight - this.height) / 2;
        width: 12;
        height: 8;
        contextType: "2d";

        onPaint: {
            this.context.reset();
            this.context.moveTo(0, 0);
            this.context.lineTo(this.width, 0);
            this.context.lineTo(this.width / 2, this.height);
            this.context.closePath();
            this.context.fillStyle = dropdownRoot.pressed ? Config.colors.dropdown.active
                                                          : Config.colors.dropdown.inactive;
            this.context.fill();
        }

        Connections {
            target: dropdownRoot;
            function onPressedChanged() {
                canvas.requestPaint();
            }
        }
    }
    contentItem: Text {
        rightPadding: dropdownRoot.indicator.width + dropdownRoot.spacing;
        text: dropdownRoot.displayText;
        font: dropdownRoot.font;
        color: Config.colors.general.foreground;
        verticalAlignment: Text.AlignVCenter;
        elide: Text.ElideRight;
    }
    background: Rectangle {
        implicitWidth: dropdownRoot.width;
        implicitHeight: dropdownRoot.font.pixelSize * dropdownRoot.heightMultiplier;
        color: Config.colors.general.secondaryBackgroundDarkened;
        border.color: dropdownRoot.pressed ? Config.colors.dropdown.active
                                           : Config.colors.general.secondaryBackgroundDarkened;
        border.width: dropdownRoot.visualFocus ? 2 : 1;
        radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;

        HoverHandler {
            cursorShape: Qt.PointingHandCursor;
        }
    }
    popup: Popup {
        width: dropdownRoot.width;
        height: Math.min(this.contentItem.implicitHeight,
                         dropdownRoot.Window.height - this.topMargin - this.bottomMargin);
        padding: 1;
        contentItem: ListView {
            id: listView;

            clip: true;
            implicitHeight: contentHeight;
            model: dropdownRoot.popup.visible ? dropdownRoot.delegateModel : null;
            currentIndex: dropdownRoot.highlightedIndex;
            delegate: Rectangle {
                required property int index;

                readonly property int lastIndex: dropdownRoot.model.length - 1;

                width: dropdownRoot.width;
                height: dropdownRoot.font.pixelSize * dropdownRoot.heightMultiplier;
                color: ListView.isCurrentItem ? Config.colors.dropdown.active
                                              : Config.colors.general.secondaryBackgroundDarkened;
                topLeftRadius: {
                    if (Config.options.appearance.rounding.enabled) {
                        if (this.index === 0)
                            return Config.options.appearance.rounding.cornerRadius;
                    }

                    return 0;
                }
                topRightRadius: {
                    if (Config.options.appearance.rounding.enabled) {
                        if (this.index === 0)
                            return Config.options.appearance.rounding.cornerRadius;
                    }

                    return 0;
                }
                bottomLeftRadius: {
                    if (Config.options.appearance.rounding.enabled) {
                        if (this.index === this.lastIndex)
                            return Config.options.appearance.rounding.cornerRadius;
                    }

                    return 0;
                }
                bottomRightRadius: {
                    if (Config.options.appearance.rounding.enabled) {
                        if (this.index === this.lastIndex)
                            return Config.options.appearance.rounding.cornerRadius;
                    }

                    return 0;
                }

                Text {
                    anchors.verticalCenter: parent.verticalCenter;

                    text: dropdownRoot.model[parent.index];
                    font: dropdownRoot.font;
                    color: Config.colors.general.foreground;
                    leftPadding: dropdownRoot.padding;
                }

                MouseArea {
                    anchors.fill: parent;

                    hoverEnabled: true;
                    cursorShape: Qt.PointingHandCursor;

                    onEntered: listView.currentIndex = parent.index;

                    onClicked: {
                        dropdownRoot.currentIndex = listView.currentIndex;
                        dropdownRoot.activated(dropdownRoot.currentIndex);
                        dropdownRoot.popup.close();
                    }
                }
            }
            focus: true;
            ScrollIndicator.vertical: ScrollIndicator {}
        }
        background: Rectangle {
            color: Config.colors.general.background;
            border.color: Config.colors.dropdown.active;
            radius: Config.options.appearance.rounding.enabled ? Config.options.appearance.rounding.cornerRadius : 0;
        }

        onOpened: {
            dropdownRoot.currentIndex = listView.currentIndex;
        }
    }
}
