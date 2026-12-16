pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property int interval: 2000
  property int warnCpu: 70
  property int critCpu: 90
  property int cpu: -1
  property int cpuTemp: -1

  property bool _started: false
  property var _lastCpu: null
  property string _cpuTempPath: ""

  function start(interval, warn, crit) {
    if (_started) return
    _started = true
    root.interval = Math.max(500, interval)
    root.warnCpu = Math.max(0, warn)
    root.critCpu = Math.max(root.warnCpu + 1, crit)
    probe.running = true
  }

  function _parseStat(raw) {
    var f = raw.substring(0, raw.indexOf("\n")).split(/\s+/)
    var total = 0
    for (var i = 1; i <= 8 && i < f.length; i++) total += Number(f[i])
    var idle = Number(f[4]) + Number(f[5])
    if (_lastCpu) {
      var dt = total - _lastCpu.total
      if (dt > 0) cpu = Math.round(100 * (1 - (idle - _lastCpu.idle) / dt))
    }
    _lastCpu = { total: total, idle: idle }
  }

  function _applyProbe(out) {
    var lines = out.split("\n")
    for (var i = 0; i < lines.length; i++) {
      var sp = lines[i].indexOf(" ")
      if (sp > 0) {
        var key = lines[i].substring(0, sp)
        var val = lines[i].substring(sp + 1)
        if (key.indexOf("cpu") === 0) {
          _cpuTempPath = val
        }
      }
    }
  }

  Process {
    id: probe
    command: ["sh", "-c",
      "for h in /sys/class/hwmon/hwmon*; do case $(cat $h/name 2>/dev/null) in k10temp|zenpower|coretemp) echo cpu $h/temp1_input; break;; esac; done; true"]
    stdout: StdioCollector { onStreamFinished: root._applyProbe(text) }
  }

  Timer {
    interval: root.interval
    running: root._started
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      statFile.reload()
      if (root._cpuTempPath !== "") cpuTempFile.reload()
    }
  }

  FileView { id: statFile; path: "/proc/stat"; onLoaded: root._parseStat(text()) }
  FileView { id: cpuTempFile; path: root._cpuTempPath; onLoaded: root.cpuTemp = Math.round(Number(text()) / 1000) }
}
