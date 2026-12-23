import "common"
import QtQuick
import Quickshell
import Quickshell.Hyprland

Row {
    id: root

    readonly property var workspaces: Hyprland.workspaces.values
    spacing: 4

    Repeater {
        model: Config.workspaces

        delegate: Rectangle {
            required property int index

            readonly property int wsId: index + 1
            readonly property var workspace: root.workspaces.find(w => w.id === wsId)
            readonly property int windowCount: workspace?.toplevels.values.length ?? 0

            anchors.verticalCenter: parent.verticalCenter
            border.color: Config.border
            color: workspace?.focused ? Config.border : windowCount > 0 ? Config.bg_alt : Config.bg
            implicitWidth: 32
            implicitHeight: 16

            Behavior on color {
                ColorAnimation {
                    duration: 200
                    easing.type: Easing.Linear
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    if (workspace)
                        workspace.activate();
                    else
                        Hyprland.dispatch('hl.dsp.focus({ workspace = "' + wsId + '" })');
                }
            }
        }
    }
}
