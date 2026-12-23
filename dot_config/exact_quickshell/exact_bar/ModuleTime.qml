import "common"
import QtQuick
import QtQuick.Controls.Fusion

Label {
    id: root

    property var date: new Date()

    color: Config.fg
    text: String(date.getHours()).padStart(2, '0') + ":" + String(date.getMinutes()).padStart(2, '0')
    font {
        bold: true
        family: Config.font.familyPropo
        pixelSize: Config.font.size
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.date = new Date()
    }
}
