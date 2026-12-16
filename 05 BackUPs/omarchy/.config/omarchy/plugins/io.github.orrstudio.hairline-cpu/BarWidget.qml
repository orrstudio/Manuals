import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.orrstudio.hairline-cpu"

  readonly property color fg: bar ? bar.barForeground : Commons.Color.foreground
  readonly property color dim: Qt.rgba(fg.r, fg.g, fg.b, 0.55)
  readonly property color hot: Commons.Color.urgent
  readonly property color gauge: Commons.Color.accent
  readonly property string family: bar ? bar.fontFamily : Style.font.family
  readonly property int size: Style.font.bodySmall

  Component.onCompleted: {
    Sampler.start(
      setting("interval", 2000),
      setting("warnCpu", 70),
      setting("critCpu", 90)
    )
  }

  implicitWidth: line.implicitWidth
  implicitHeight: barSize

  readonly property int loadWidth: 25

  function cpuColor(value) {
    if (value < 0) return root.dim
    if (value >= Sampler.critCpu) return root.hot
    if (value >= Sampler.warnCpu) return root.gauge
    return root.dim
  }

  function tempColor(value) {
    if (value < 0) return root.dim
    if (value >= Sampler.critCpu) return root.hot
    if (value >= Sampler.warnCpu) return root.gauge
    return root.dim
  }

  Row {
    id: line
    spacing: Style.space(2)
    anchors.verticalCenter: parent.verticalCenter

    Image {
      source: "CPU.png"
      width: 14
      height: 14
      fillMode: Image.PreserveAspectFit
    }

    // CPU load + fixed-width hairline underneath
    Item {
      width: loadWidth
      height: 16

      Text {
        id: loadText
        anchors.right: parent.right
        text: Sampler.cpu < 0 ? "–" : Sampler.cpu + "%"
        color: cpuColor(Sampler.cpu)
        font.family: root.family
        font.pixelSize: root.size
      }

      Rectangle {
        anchors.top: loadText.bottom
        anchors.topMargin: 1
        width: parent.width
        height: 2
        radius: 1
        color: Qt.rgba(root.fg.r, root.fg.g, root.fg.b, 0.12)

        Rectangle {
          height: parent.height
          radius: 1
          width: Sampler.cpu >= 0 ? parent.width * Math.max(0, Math.min(100, Sampler.cpu)) / 100 : 0
          color: cpuColor(Sampler.cpu)
          Behavior on width { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
        }
      }
    }

    // CPU temperature
    Text {
      horizontalAlignment: Text.AlignRight
      text: Sampler.cpuTemp < 0 ? "–°" : Sampler.cpuTemp + "°"
      color: tempColor(Sampler.cpuTemp)
      font.family: root.family
      font.pixelSize: root.size
    }
  }
}
