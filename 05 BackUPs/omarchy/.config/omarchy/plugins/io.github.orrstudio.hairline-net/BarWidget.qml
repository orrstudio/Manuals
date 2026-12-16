import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.orrstudio.hairline-net"

  readonly property color fg: bar ? bar.barForeground : Commons.Color.foreground
  readonly property color dim: Qt.rgba(fg.r, fg.g, fg.b, 0.55)
  readonly property string family: bar ? bar.fontFamily : Style.font.family
  readonly property int size: Style.font.bodySmall

  Component.onCompleted: Sampler.start(setting("interval", 2000))

  // Компактный вид в баре: ↓12.5K ↑3.4M
  // Суффиксы: b / K / M / G (B вместо b — одна буква, если нужно)
  function formatSpeed(bytesPerSec) {
    var n = Number(bytesPerSec)
    if (!isFinite(n) || n < 0) n = 0
    if (n < 1024) return Math.round(n) + "b"
    if (n < 1024 * 1024) return (n / 1024).toFixed(1) + "K"
    if (n < 1024 * 1024 * 1024) return (n / (1024 * 1024)).toFixed(1) + "M"
    return (n / (1024 * 1024 * 1024)).toFixed(2) + "G"
  }

  implicitWidth: line.implicitWidth
  implicitHeight: barSize

  Row {
    id: line
    spacing: 0
    anchors.verticalCenter: parent.verticalCenter

    // Download
    Text {
      text: "↓"
      color: root.dim
      font.family: root.family
      font.pixelSize: root.size
    }

    Text {
      id: netDownText
      text: formatSpeed(Sampler.netDown)
      color: Sampler.netDown <= 0 ? root.dim : Commons.Color.accent
      font.family: root.family
      font.pixelSize: root.size
    }

    // Один пробел между приёмом и передачей
    Text {
      text: " "
      color: root.dim
      font.family: root.family
      font.pixelSize: root.size
    }

    // Upload
    Text {
      text: "↑"
      color: root.dim
      font.family: root.family
      font.pixelSize: root.size
    }

    Text {
      id: netUpText
      text: formatSpeed(Sampler.netUp)
      color: Sampler.netUp <= 0 ? root.dim : Commons.Color.accent
      font.family: root.family
      font.pixelSize: root.size
    }
  }
}
