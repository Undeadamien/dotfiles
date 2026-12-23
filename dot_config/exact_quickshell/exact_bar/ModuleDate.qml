import "common"
import QtQuick
import QtQuick.Controls.Fusion

Label {
    id: root

    property var date: new Date()

    color: Config.fg
    text: Qt.locale().toString(date, "yy-MM-dd ddd")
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
