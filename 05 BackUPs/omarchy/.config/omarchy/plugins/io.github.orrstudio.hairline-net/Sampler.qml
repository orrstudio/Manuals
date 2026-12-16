pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property int interval: 2000
  property double netDown: 0  // bytes/sec
  property double netUp: 0    // bytes/sec

  property bool _started: false

  // Throughput tracking, mirroring omarchy.network Model.throughputState.
  property real _prevRx: 0
  property real _prevTx: 0
  property real _prevTime: 0
  property string _prevIface: ""

  function start(interval) {
    if (_started) return
    _started = true
    root.interval = Math.max(500, interval)
    probe.running = true
  }

  function _applyProbe(out) {
    var lines = out.split("\n")
    var found = false
    for (var i = 0; i < lines.length; i++) {
      var line = lines[i]
      if (line.indexOf("net ") === 0) {
        var parts = line.substring(4).split(/\s+/)
        var rx = Number(parts[0])
        var tx = Number(parts[1])
        var iface = parts[2] || ""
        if (!isNaN(rx) && !isNaN(tx)) {
          var now = Date.now() / 1000
          if (iface !== root._prevIface || root._prevTime === 0) {
            // First sample, or interface changed: seed without a spike.
            root._prevIface = iface
            root._prevRx = rx
            root._prevTx = tx
            root._prevTime = now
            root.netDown = 0
            root.netUp = 0
          } else {
            var dt = now - root._prevTime
            if (dt > 0) {
              root.netDown = Math.max(0, (rx - root._prevRx) / dt)
              root.netUp = Math.max(0, (tx - root._prevTx) / dt)
            }
            root._prevRx = rx
            root._prevTx = tx
            root._prevTime = now
          }
          found = true
        }
      }
    }
    if (!found) {
      root.netDown = 0
      root.netUp = 0
    }
  }

  Process {
    id: probe
    command: ["sh", "-c",
      "dev=$(ip route get 1.1.1.1 2>/dev/null | awk '{ for (i = 1; i <= NF; i++) if ($i == \"dev\") { print $(i + 1); exit } }'); " +
      "if [ -n \"$dev\" ]; then " +
      "  rx=$(cat /sys/class/net/$dev/statistics/rx_bytes 2>/dev/null); " +
      "  tx=$(cat /sys/class/net/$dev/statistics/tx_bytes 2>/dev/null); " +
      "  [ -n \"$rx\" ] && [ -n \"$tx\" ] && echo net $rx $tx $dev; " +
      "fi; true"]
    stdout: StdioCollector { onStreamFinished: root._applyProbe(text) }
  }

  Timer {
    interval: root.interval
    running: root._started
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      probe.running = false
      probe.running = true
    }
  }
}
