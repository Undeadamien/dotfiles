import "common"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Row {
    id: root

    property Item anchorItem: root
    property var menu: null

    spacing: 4
    visible: SystemTray.items.values.length > 0

    function openMenu(menu, item) {
        if (!menu)
            return;
        anchorItem = item;
        root.menu = menu;
    }
    function closeMenu() {
        root.menu = null;
    }

    Repeater {
        model: SystemTray.items
        IconImage {
            id: icon
            required property SystemTrayItem modelData
            source: modelData.icon
            implicitSize: 14

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                onClicked: event => {
                    if (event.button === Qt.RightButton) {
                        if (menuWindow.visible && root.anchorItem === icon)
                            root.closeMenu();
                        else
                            root.openMenu(modelData.menu, icon);
                    } else {
                        root.closeMenu();
                        if (event.button === Qt.LeftButton)
                            modelData.activate();
                        else if (event.button === Qt.MiddleButton)
                            modelData.secondaryActivate();
                    }
                }
                onWheel: wheel => {
                    const d = wheel.angleDelta;
                    if (d.x)
                        modelData.scroll(d.x / 120, false);
                    if (d.y)
                        modelData.scroll(d.y / 120, false);
                    wheel.accepted = true;
                }
            }
        }
    }

    PopupWindow {
        id: menuWindow
        visible: root.menu !== null
        anchor.item: root.anchorItem
        anchor.edges: Edges.Bottom
        anchor.gravity: Edges.Bottom
        anchor.adjustment: PopupAdjustment.All
        color: "transparent"
        implicitWidth: Math.ceil(panel.implicitWidth)
        implicitHeight: Math.ceil(panel.implicitHeight)

        HyprlandFocusGrab {
            windows: [menuWindow]
            active: menuWindow.backingWindowVisible
            onCleared: root.closeMenu()
        }

        Rectangle {
            id: panel
            implicitWidth: Math.max(100, Math.ceil(menuLayout.implicitWidth + 2))
            implicitHeight: Math.ceil(menuLayout.implicitHeight + 2)
            opacity: menuLayout.implicitHeight > 0 ? 1 : 0
            color: Config.bg
            border.color: Config.border
            border.width: 1

            QsMenuOpener {
                id: opener
                menu: root.menu
            }
            ColumnLayout {
                id: menuLayout
                anchors.fill: parent
                anchors.margins: 1
                spacing: 0

                Repeater {
                    model: opener.children
                    delegate: Rectangle {
                        id: entry
                        required property var modelData
                        readonly property bool sep: modelData.isSeparator

                        Layout.fillWidth: true
                        Layout.preferredWidth: sep ? 0 : label.implicitWidth + 12
                        Layout.preferredHeight: sep ? 1 : Math.max(18, label.implicitHeight + 2)
                        Layout.margins: sep ? 2 : 0
                        color: sep ? Config.border : (entryArea.containsMouse && modelData.enabled ? Config.bg_alt : "transparent")
                        opacity: sep ? 0.7 : 1

                        Text {
                            id: label
                            visible: !entry.sep
                            x: 6
                            anchors.verticalCenter: parent.verticalCenter
                            text: (entry.modelData.text || "(untitled)") + (entry.modelData.hasChildren ? "  >" : "")
                            color: entry.modelData.enabled ? Config.fg : Config.border
                            font.bold: Config.font.bold
                            font.family: Config.font.familyPropo
                            font.pixelSize: Config.font.size
                        }
                        MouseArea {
                            id: entryArea
                            anchors.fill: parent
                            enabled: !entry.sep
                            hoverEnabled: true
                            onClicked: {
                                if (!entry.modelData.enabled)
                                    return;
                                if (entry.modelData.hasChildren) {
                                    root.menu = entry.modelData.menu ?? entry.modelData;
                                } else {
                                    entry.modelData.triggered();
                                    root.closeMenu();
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
