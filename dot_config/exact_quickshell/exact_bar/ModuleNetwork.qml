import "common"
import QtQuick
import QtQuick.Controls.Fusion
import Quickshell.Networking

Label {
    readonly property var wired: Networking.devices.values.find(d => d.type === DeviceType.Wired)
    readonly property var wifi: Networking.devices.values.find(d => d.type === DeviceType.Wifi)
    readonly property var wifiNetwork: wifi ? wifi.networks.values.find(n => n.connected) : null

    color: Config.fg
    text: wifiNetwork ? "NET:" + Math.round((wifiNetwork.signalStrength ?? 0) * 100) : wired ? "NET:ON" : "NET:--"
    font {
        bold: true
        family: Config.font.familyPropo
        pixelSize: Config.font.size
    }
}
