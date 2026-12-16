import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.orrstudio.hairline-gpu"

  readonly property color fg: bar ? bar.barForeground : Commons.Color.foreground
  readonly property color dim: Qt.rgba(fg.r, fg.g, fg.b, 0.55)
  readonly property color hot: Commons.Color.urgent
  readonly property color gauge: Commons.Color.accent
  readonly property string family: bar ? bar.fontFamily : Style.font.family
  readonly property int size: Style.font.bodySmall

  Component.onCompleted: {
    Sampler.start(
      setting("interval", 2000),
      setting("gpu", "nvidia"),
      setting("warnGpu", 70),
      setting("critGpu", 90)
    )
  }

  implicitWidth: line.implicitWidth
  implicitHeight: barSize

  readonly property int loadWidth: 25

  function loadColor(value) {
    if (value < 0) return root.dim
    if (value >= Sampler.critGpu) return root.hot
    if (value >= Sampler.warnGpu) return root.gauge
    return root.dim
  }

  function tempColor(value) {
    if (value < 0) return root.dim
    if (value >= Sampler.critGpu) return root.hot
    if (value >= Sampler.warnGpu) return root.gauge
    return root.dim
  }

  Row {
    id: line
    spacing: Style.space(2)
    anchors.verticalCenter: parent.verticalCenter

    Image {
      source: "GPU.png"
      width: 14
      height: 14
      fillMode: Image.PreserveAspectFit
    }

    // GPU load + fixed-width hairline underneath
    Item {
      width: loadWidth
      height: 16

      Text {
        id: loadText
        anchors.right: parent.right
        text: Sampler.gpu < 0 ? "–" : Sampler.gpu + "%"
        color: loadColor(Sampler.gpu)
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
          width: Sampler.gpu >= 0 ? parent.width * Math.max(0, Math.min(100, Sampler.gpu)) / 100 : 0
          color: loadColor(Sampler.gpu)
          Behavior on width { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
        }
      }
    }

    // GPU temperature
    Text {
      horizontalAlignment: Text.AlignRight
      text: Sampler.gpuTemp < 0 ? "–°" : Sampler.gpuTemp + "°"
      color: tempColor(Sampler.gpuTemp)
      font.family: root.family
      font.pixelSize: root.size
    }
  }
}
