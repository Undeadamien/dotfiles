import "common"
import QtQuick
import QtQuick.Controls.Fusion
import Quickshell
import Quickshell.Io
import Quickshell.Services.Mpris

Label {
    id: root

    readonly property var mpdPlayer: Mpris.players.values.find(p => p.identity === "Music Player Daemon")
    readonly property real step: 0.05
    readonly property string volume: mpdPlayer ? String(Math.round(mpdPlayer.volume * 100)).padStart(2, '0') : ""
    readonly property string title: {
        if (!mpdPlayer)
            return "";
        const meta = mpdPlayer.metadata;
        if (meta["xesam:title"])
            return meta["xesam:title"];
        const url = meta["xesam:url"];
        if (!url)
            return "";
        const name = url.substring(url.lastIndexOf("/") + 1);
        const dot = name.lastIndexOf(".");
        return dot > 0 ? name.substring(0, dot) : name;
    }

    visible: !!mpdPlayer
    text: !mpdPlayer || !title ? "MPD:STP" : mpdPlayer.isPlaying ? "MPD:PLY" : "MPD:PSD"
    color: Config.fg
    font {
        bold: true
        family: Config.font.familyPropo
        pixelSize: Config.font.size
    }

    function adjustVolume(delta) {
        if (!mpdPlayer)
            return;
        mpdPlayer.volume = Math.round(Math.min(1, Math.max(0, mpdPlayer.volume + delta)) * 100) / 100;
    }

    PopupWindow {
        id: popup

        visible: false
        anchor.item: root
        anchor.edges: Edges.Bottom
        anchor.gravity: Edges.Bottom
        anchor.adjustment: PopupAdjustment.All
        implicitWidth: volumeLabel.implicitWidth
        implicitHeight: volumeLabel.implicitHeight
        color: Config.bg

        Label {
            id: volumeLabel

            text: "Volume: " + root.volume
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

    Process {
        id: rmpcAddAll
        command: ["sh", "-c", "mpc clear; mpc add /; mpc play"]
    }

    Process {
        id: rmpcOpener
        command: ["sh", "-c", "kitty -e rmpc"]
        environment: ({
                // Prevents half-block rendering on the album art.
                TMUX: null,
                TMUX_PANE: null
            })
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        hoverEnabled: true
        onClicked: event => {
            if (event.button === Qt.LeftButton) {
                if (title)
                    mpdPlayer.togglePlaying();
                else
                    rmpcAddAll.running = true;
            } else if (event.button === Qt.RightButton) {
                rmpcOpener.startDetached();
            }
        }
        onWheel: wheel => {
            popup.visible = true;
            if (wheel.angleDelta.y)
                adjustVolume(wheel.angleDelta.y > 0 ? step : -step);
            wheel.accepted = true;
        }
        onExited: popup.visible = false
    }
}
