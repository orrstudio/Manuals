pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property int interval: 2000
  property int warnTemp: 50
  property int critTemp: 70
  property int disk0Temp: -1
  property int disk1Temp: -1

  property bool _started: false

  function start(interval, warn, crit) {
    if (_started) return
    _started = true
    root.interval = Math.max(500, interval)
    root.warnTemp = Math.max(0, warn)
    root.critTemp = Math.max(root.warnTemp + 1, crit)
    probe.running = true
  }

  function _applyProbe(out) {
    var lines = out.split("\n")
    var temps = []
    for (var i = 0; i < lines.length; i++) {
      var line = lines[i]
      if (!line) continue
      var val = Number(line)
      if (!isNaN(val)) {
        temps.push(Math.round(val / 1000))
      }
    }
    temps.sort(function(a, b) { return b - a })
    root.disk0Temp = temps.length > 0 ? temps[0] : -1
    root.disk1Temp = temps.length > 1 ? temps[1] : -1
  }

  Process {
    id: probe
    command: ["sh", "-c",
      "for h in /sys/class/hwmon/hwmon*/; do " +
      "  for t in \"$h\"temp*_input; do " +
      "    [ -r \"$t\" ] && cat \"$t\" 2>/dev/null; " +
      "  done; " +
      "done; true"]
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
