import "common"
import QtQuick
import QtQuick.Controls.Fusion
import Quickshell
import Quickshell.Services.UPower

Label {
    id: root

    readonly property var battery: UPower.devices.values.find(d => d.isLaptopBattery)
    readonly property bool charging: battery ? battery.state === UPowerDeviceState.Charging : false
    readonly property color batteryColor: battery ? lerpColor(Config.bg_alt, Config.fg, battery.percentage) : Config.fg

    property real pulse: 0

    visible: battery !== undefined
    text: battery ? "BAT:" + String(Math.floor(battery.percentage * 100)).padStart(2, '0') : ""
    color: battery ? (charging ? lerpColor(Config.fg, Config.border, pulse) : batteryColor) : Config.fg
    font {
        bold: true
        family: Config.font.familyPropo
        pixelSize: Config.font.size
    }

    function lerpColor(c1, c2, f) {
        f = Math.max(0, Math.min(1, f));
        return Qt.rgba(c1.r + (c2.r - c1.r) * f, c1.g + (c2.g - c1.g) * f, c1.b + (c2.b - c1.b) * f, c1.a + (c2.a - c1.a) * f);
    }

    SequentialAnimation on pulse {
        running: root.charging
        loops: Animation.Infinite
        NumberAnimation {
            from: 0
            to: 1
            duration: 2000
            easing.type: Easing.Linear
        }
        NumberAnimation {
            from: 1
            to: 0
            duration: 2000
            easing.type: Easing.Linear
        }
    }

    HoverHandler {
        onHoveredChanged: popup.visible = hovered
    }

    PopupWindow {
        id: popup

        visible: false
        anchor.item: root
        anchor.edges: Edges.Bottom
        anchor.gravity: Edges.Bottom
        anchor.adjustment: PopupAdjustment.All
        implicitWidth: statusLabel.implicitWidth
        implicitHeight: statusLabel.implicitHeight
        color: Config.bg

        Label {
            id: statusLabel

            text: {
                if (!battery)
                    return "";
                const state = UPowerDeviceState.toString(battery.state);
                const seconds = battery.timeToFull || battery.timeToEmpty;
                if (!seconds)
                    return `${state}: --:--:--`;
                const hours = Math.floor(seconds / 3600);
                const minutes = Math.floor((seconds % 3600) / 60);
                const secs = Math.floor(seconds % 60);
                const time = [hours, minutes, secs].map(v => String(v).padStart(2, '0')).join(':');
                return `${state}: ${time}`;
            }
            color: Config.fg
            padding: 6
            font {
                bold: true
                family: Config.font.familyPropo
                pixelSize: Config.font.size
            }
        }

        Rectangle {
            anchors.fill: parent
            border.color: Config.border
            border.width: 1
            color: "transparent"
        }
    }
}
