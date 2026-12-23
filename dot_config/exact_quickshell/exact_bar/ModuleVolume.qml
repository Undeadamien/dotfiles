import "common"
import QtQuick
import QtQuick.Controls.Fusion
import Quickshell.Services.Pipewire

Label {
    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var audio: sink?.audio
    readonly property real step: 0.05

    color: Config.fg
    text: (audio?.muted ? "MUT:" : "VOL:") + String(Math.round((audio?.volume ?? 0) * 100)).padStart(2, '0')
    font {
        bold: true
        family: Config.font.familyPropo
        pixelSize: Config.font.size
    }

    PwObjectTracker {
        objects: [sink]
    }

    MouseArea {
        anchors.fill: parent
        onClicked: if (audio)
            audio.muted = !audio.muted
        onWheel: wheel => {
            if (audio && wheel.angleDelta.y) {
                const delta = wheel.angleDelta.y > 0 ? step : -step;
                audio.volume = Math.round(Math.min(1, Math.max(0, audio.volume + delta)) * 100) / 100;
            }
            wheel.accepted = true;
        }
    }
}
