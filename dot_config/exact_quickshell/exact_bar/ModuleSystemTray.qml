import "common"
import QtQuick
import QtQuick.Controls.Fusion
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Row {
    id: root

    required property PanelWindow parentwindow

    property var menuStack: []
    property Item anchorItem: root

    spacing: 4
    visible: SystemTray.items.values.length > 0

    function openMenu(menu, item) {
        if (!menu)
            return;
        anchorItem = item;
        menuStack = [{ menu: menu }];
    }

    function closeMenu() {
        menuStack = [];
        anchorItem = root;
    }

    function openSubMenu(entry, depth) {
        const menu = entry.menu ?? entry;
        if (!menu)
            return;
        menuStack = menuStack.slice(0, depth + 1).concat([{ menu: menu }]);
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
                    if (event.button === Qt.LeftButton) {
                        root.closeMenu();
                        modelData.activate();
                    } else if (event.button === Qt.RightButton) {
                        if (menuWindow.visible && root.menuStack.length > 0 && root.menuStack[0].menu === modelData.menu)
                            root.closeMenu();
                        else
                            root.openMenu(modelData.menu, icon);
                    } else if (event.button === Qt.MiddleButton) {
                        root.closeMenu();
                        modelData.secondaryActivate();
                    }
                }
                onWheel: wheel => {
                    const dx = wheel.angleDelta.x / 120;
                    const dy = wheel.angleDelta.y / 120;
                    if (dx !== 0)
                        modelData.scroll(dx, false);
                    if (dy !== 0)
                        modelData.scroll(dy, false);
                    wheel.accepted = true;
                }
            }
        }
    }

    PopupWindow {
        id: menuWindow

        visible: root.menuStack.length > 0
        anchor.item: root.anchorItem
        anchor.edges: Edges.Bottom
        anchor.gravity: Edges.Bottom
        anchor.adjustment: PopupAdjustment.All
        color: "transparent"

        implicitWidth: Math.ceil(panelsRow.implicitWidth)
        implicitHeight: Math.ceil(panelsRow.implicitHeight)

        HyprlandFocusGrab {
            windows: [menuWindow]
            // Wait until the popup is actually mapped; an input grab created
            // before then never activates, so outside clicks aren't caught.
            active: menuWindow.backingWindowVisible
            onCleared: root.closeMenu()
        }

        Row {
            id: panelsRow
            spacing: -1

            Repeater {
                id: panels
                model: root.menuStack

                delegate: Rectangle {
                    id: panel

                    required property var modelData
                    required property int index

                    readonly property int depth: index
                    readonly property int minWidth: depth === 0 ? Math.max(100, Math.ceil(root.anchorItem ? root.anchorItem.width : 0)) : 100
                    readonly property bool ready: height > 2

                    y: depth * 10
                    implicitWidth: Math.max(minWidth, Math.ceil(menuColumn.implicitWidth + 2))
                    implicitHeight: Math.ceil(menuColumn.implicitHeight + 2)
                    width: implicitWidth
                    height: implicitHeight
                    color: ready ? Config.bg : "transparent"
                    border.color: Config.border
                    border.width: ready ? 1 : 0

                    QsMenuOpener {
                        id: opener
                        menu: panel.modelData.menu
                    }

                    Column {
                        id: menuColumn
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 1
                        anchors.topMargin: 1
                        opacity: panel.ready ? 1 : 0

                        Repeater {
                            model: opener.children

                            delegate: Rectangle {
                                id: entryRect

                                required property var modelData

                                readonly property bool sep: modelData.isSeparator
                                readonly property bool enabledEntry: modelData.enabled !== false
                                readonly property bool hasSub: modelData.hasChildren

                                implicitWidth: sep ? (panel.minWidth - 2) : (row.implicitWidth + 12)
                                implicitHeight: sep ? 5 : Math.max(18, row.implicitHeight + 2)
                                width: Math.max(menuColumn.width, implicitWidth)
                                height: implicitHeight
                                color: sep ? "transparent" : (entryArea.containsMouse && enabledEntry ? Config.bg_alt : "transparent")

                                Rectangle {
                                    visible: entryRect.sep
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.leftMargin: 4
                                    anchors.rightMargin: 4
                                    height: 1
                                    color: Config.border
                                    opacity: 0.7
                                }

                                Row {
                                    id: row
                                    visible: !entryRect.sep
                                    x: 6
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 8

                                    Label {
                                        text: entryRect.modelData.text !== "" ? entryRect.modelData.text : "(untitled)"
                                        color: entryRect.enabledEntry ? Config.fg : Config.border
                                        font {
                                            bold: true
                                            family: Config.font.familyPropo
                                            pixelSize: Config.font.size
                                        }
                                    }

                                    Label {
                                        visible: entryRect.hasSub
                                        text: ">"
                                        color: entryRect.enabledEntry ? Config.border : Config.bg_mid
                                        font {
                                            bold: true
                                            family: Config.font.familyPropo
                                            pixelSize: Config.font.size
                                        }
                                    }
                                }

                                MouseArea {
                                    id: entryArea
                                    anchors.fill: parent
                                    enabled: !entryRect.sep
                                    hoverEnabled: true
                                    acceptedButtons: Qt.LeftButton
                                    onClicked: {
                                        if (!entryRect.enabledEntry)
                                            return;
                                        if (entryRect.hasSub) {
                                            root.openSubMenu(entryRect.modelData, panel.depth);
                                        } else {
                                            if (entryRect.modelData.triggered)
                                                entryRect.modelData.triggered();
                                            else if (entryRect.modelData.activate)
                                                entryRect.modelData.activate();
                                            root.closeMenu();
                                        }
                                    }
                                    onEntered: {
                                        if (entryRect.hasSub && entryRect.enabledEntry)
                                            root.openSubMenu(entryRect.modelData, panel.depth);
                                        else if (!entryRect.sep && panel.depth < root.menuStack.length - 1)
                                            root.menuStack = root.menuStack.slice(0, panel.depth + 1);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
