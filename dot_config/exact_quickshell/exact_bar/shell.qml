//@ pragma UseQApplication
import "common"
import QtQuick
import QtQuick.Controls.Fusion
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Mpris
import Quickshell.Services.SystemTray
import Quickshell.Services.UPower
import Quickshell.Wayland

PanelWindow {
    id: root

    readonly property int spacing_: 4

    readonly property bool hasMpd: Mpris.players.values.some(p => p.identity === "Music Player Daemon")
    readonly property bool hasBattery: UPower.devices.values.some(d => d.isLaptopBattery)
    readonly property bool hasTray: SystemTray.items.values.length != 0

    color: Config.bg
    implicitHeight: 26

    WlrLayershell.namespace: "quickshell_bar"

    anchors {
        left: true
        right: true
        top: true
    }

    Rectangle {
        height: 2
        color: Config.border
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
    }

    Rectangle {
        height: 1
        opacity: 0.8
        color: Config.bg
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
    }

    component Sep: Label {
        text: "|"
        color: Config.fg
        font {
            bold: false
            family: Config.font.familyPropo
            pixelSize: Config.font.size
        }
    }

    GlobalShortcut {
        name: "bar-visibility"
        description: "Toggle bar visibility"
        onPressed: root.visible = !root.visible
    }

    RowLayout {
        anchors.left: parent.left
        anchors.leftMargin: 8
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing_

        ModuleDate {}
        Sep {}
        ModuleTime {}
        Sep {
            visible: root.hasMpd
        }
        Loader {
            active: root.hasMpd
            visible: root.hasMpd
            sourceComponent: ModuleMpris {}
        }
    }

    RowLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter

        ModuleWorkspace {}
    }

    RowLayout {
        anchors.right: parent.right
        anchors.rightMargin: 8
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing_

        ModuleSystemTray {}
        Sep {
            visible: root.hasTray
        }
        Loader {
            active: root.hasBattery
            visible: root.hasBattery
            sourceComponent: ModuleBattery {}
        }
        Sep {
            visible: root.hasBattery
        }
        ModuleVolume {}
        Sep {}
        ModuleNetwork {}
        Sep {}
        ModuleNotifications {}
    }
}
