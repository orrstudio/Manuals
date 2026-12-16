pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property int interval: 2000
  property string gpuMode: "nvidia"
  property int warnGpu: 70
  property int critGpu: 90
  property int gpu: -1
  property int gpuTemp: -1
  property bool gpuAvailable: false

  property bool _started: false
  property bool _nvidia: false
  property bool _nvidiaSeen: false

  function start(interval, gpuMode, warn, crit) {
    if (_started) return
    _started = true
    root.interval = Math.max(500, interval)
    root.gpuMode = gpuMode
    root.warnGpu = Math.max(0, warn)
    root.critGpu = Math.max(root.warnGpu + 1, crit)
    probe.running = true
  }

  function _applyProbe(out) {
    var lines = out.split("\n")
    for (var i = 0; i < lines.length; i++) {
      if (lines[i] === "nvidia 1") {
        _nvidia = true
      }
    }
  }

  Process {
    id: probe
    command: ["sh", "-c",
      "command -v nvidia-smi >/dev/null && echo nvidia 1; true"]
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

  Process {
    id: gpuProc
    running: root._nvidia
    command: ["nvidia-smi", "--query-gpu=utilization.gpu,temperature.gpu",
              "--format=csv,noheader,nounits", "--id=0", "-lms", String(root.interval)]
    stdout: SplitParser {
      onRead: function(line) {
        var f = line.split(",")
        if (f.length < 2 || isNaN(Number(f[0]))) return
        root.gpu = Number(f[0])
        root.gpuTemp = Number(f[1])
        root.gpuAvailable = true
        root._nvidiaSeen = true
      }
    }
    onExited: if (root._nvidiaSeen) gpuRestart.start()
  }

  Timer { id: gpuRestart; interval: 30000; onTriggered: gpuProc.running = true }
}
