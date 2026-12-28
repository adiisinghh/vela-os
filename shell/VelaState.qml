pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

// Shared state for the Vela shell: clock, system info, audio, battery,
// brightness and network. All external commands use fork+exec (never a
// shell-built string interpolating untrusted input).
Singleton {
    id: state

    readonly property string time: Qt.formatDateTime(clock.date, "HH:mm")
    readonly property string date: Qt.formatDateTime(clock.date, "ddd d MMM")

    property string mode: "full"
    property string hostname: "vela"
    property string kernel: "linux"
    property int volume: 50
    property bool muted: false
    property int battery: -1
    property bool charging: false
    property string network: "unknown"
    property int brightness: -1
    property bool wifi: false
    property bool bluetooth: false

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Process {
        id: envProbe
        command: ["sh", "-c", "printf '%s\\n%s' \"$VELA_MODE\" \"$(cat /etc/hostname 2>/dev/null)\""]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n");
                if (lines.length > 0 && lines[0]) state.mode = lines[0];
                if (lines.length > 1 && lines[1]) state.hostname = lines[1];
            }
        }
    }

    Process {
        id: kernelProbe
        command: ["uname", "-r"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: state.kernel = text.trim()
        }
    }

    Process {
        id: volumeProbe
        command: ["sh", "-c", "pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | head -n1; pactl get-sink-mute @DEFAULT_SINK@ 2>/dev/null"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n");
                const m = /(\d+)%/.exec(lines[0] || "");
                if (m) state.volume = Number(m[1]);
                state.muted = (lines[1] || "").indexOf("yes") >= 0;
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: {
            volumeProbe.running = true;
            statusProbe.running = true;
        }
    }

    Process {
        id: statusProbe
        command: ["sh", "-c", [
            "nmcli -g GENERAL.STATE device show 2>/dev/null | head -n1",
            "cat /sys/class/power_supply/BAT0/capacity 2>/dev/null || echo -1",
            "cat /sys/class/power_supply/BAT0/status 2>/dev/null || echo unknown",
            "brightnessctl get 2>/dev/null || echo -1",
            "rfkill list wifi 2>/dev/null | grep -q 'Soft blocked: no' && echo on || echo off",
            "rfkill list bluetooth 2>/dev/null | grep -q 'Soft blocked: no' && echo on || echo off"
        ].join("; ")]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n");
                state.network = lines[0] || "unknown";
                state.battery = Number(lines[1] || -1);
                state.charging = (lines[2] || "") === "Charging";
                state.brightness = Number(lines[3] || -1);
                state.wifi = (lines[4] || "") === "on";
                state.bluetooth = (lines[5] || "") === "on";
            }
        }
    }

    Process {
        id: actionProc
        stdout: StdioCollector {}
    }

    function run(cmd) {
        actionProc.command = ["sh", "-c", cmd];
        actionProc.running = true;
    }

    function setVolume(v) {
        state.volume = Math.max(0, Math.min(100, v));
        run("pactl set-sink-volume @DEFAULT_SINK@ " + state.volume + "%");
    }

    function toggleMute() {
        state.muted = !state.muted;
        run("pactl set-sink-mute @DEFAULT_SINK@ " + (state.muted ? "1" : "0"));
    }

    function setBrightness(v) {
        state.brightness = Math.max(1, Math.min(100, v));
        run("brightnessctl set " + state.brightness + "%");
    }

    function toggleWifi() {
        state.wifi = !state.wifi;
        run("nmcli radio wifi " + (state.wifi ? "on" : "off"));
    }

    function toggleBluetooth() {
        state.bluetooth = !state.bluetooth;
        run("rfkill " + (state.bluetooth ? "unblock" : "block") + " bluetooth");
    }

    function launch(cmd) {
        run("nohup " + cmd + " >/dev/null 2>&1 &");
    }
}
