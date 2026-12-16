pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property int interval: 2000
  property int warnMem: 70
  property int critMem: 90
  property int warnSwap: 70
  property int critSwap: 90
  property int mem: -1
  property int swap: -1

  property bool _started: false

  function start(interval, warnMem, critMem, warnSwap, critSwap) {
    if (_started) return
    _started = true
    root.interval = Math.max(500, interval)
    root.warnMem = Math.max(0, warnMem)
    root.critMem = Math.max(root.warnMem + 1, critMem)
    root.warnSwap = Math.max(0, warnSwap)
    root.critSwap = Math.max(root.warnSwap + 1, critSwap)
    memFile.reload()
  }

  function _parseMeminfo(raw) {
    var total = Number((raw.match(/MemTotal:\s+(\d+)/) || [])[1] || 0)
    var avail = Number((raw.match(/MemAvailable:\s+(\d+)/) || [])[1] || 0)
    var swapTotal = Number((raw.match(/SwapTotal:\s+(\d+)/) || [])[1] || 0)
    var swapFree = Number((raw.match(/SwapFree:\s+(\d+)/) || [])[1] || 0)

    if (total > 0) {
      root.mem = Math.round(100 * (total - avail) / total)
    } else {
      root.mem = -1
    }

    if (swapTotal > 0) {
      root.swap = Math.round(100 * (swapTotal - swapFree) / swapTotal)
    } else {
      root.swap = -1
    }
  }

  Timer {
    interval: root.interval
    running: root._started
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      memFile.reload()
    }
  }

  FileView { id: memFile; path: "/proc/meminfo"; onLoaded: root._parseMeminfo(text()) }
}
