import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.orrstudio.hairline-ram"

  readonly property color fg: bar ? bar.barForeground : Commons.Color.foreground
  readonly property color dim: Qt.rgba(fg.r, fg.g, fg.b, 0.55)
  readonly property color hot: Commons.Color.urgent
  readonly property color gauge: Commons.Color.accent
  readonly property string family: bar ? bar.fontFamily : Style.font.family
  readonly property int size: Style.font.bodySmall

  Component.onCompleted: {
    Sampler.start(
      setting("interval", 2000),
      setting("warnMem", 70),
      setting("critMem", 90),
      setting("warnSwap", 70),
      setting("critSwap", 90)
    )
  }

  implicitWidth: line.implicitWidth + Style.space(4)
  implicitHeight: barSize

  readonly property int loadWidth: 25

  function memColor(value) {
    if (value < 0) return root.dim
    if (value >= Sampler.critMem) return root.hot
    if (value >= Sampler.warnMem) return root.gauge
    return root.dim
  }

  function swapColor(value) {
    if (value < 0) return root.dim
    if (value >= Sampler.critSwap) return root.hot
    if (value >= Sampler.warnSwap) return root.gauge
    return root.dim
  }

  Row {
    id: line
    spacing: Style.space(2)
    anchors.verticalCenter: parent.verticalCenter

    Image {
      source: "RAM.png"
      width: 14
      height: 14
      fillMode: Image.PreserveAspectFit
    }

    // RAM value + fixed-width hairline underneath
    Item {
      width: loadWidth
      height: 16

      Text {
        id: loadText
        anchors.right: parent.right
        text: Sampler.mem >= 0 ? Sampler.mem + "%" : "–%"
        color: memColor(Sampler.mem)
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
          width: Sampler.mem >= 0 ? parent.width * Math.max(0, Math.min(100, Sampler.mem)) / 100 : 0
          color: memColor(Sampler.mem)
          Behavior on width { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
        }
      }
    }

    // Swap value + fixed-width hairline underneath
    Item {
      width: loadWidth
      height: 16

      Text {
        id: swapText
        anchors.right: parent.right
        text: Sampler.swap >= 0 ? Sampler.swap + "%" : "–%"
        color: swapColor(Sampler.swap)
        font.family: root.family
        font.pixelSize: root.size
      }

      Rectangle {
        anchors.top: swapText.bottom
        anchors.topMargin: 1
        width: parent.width
        height: 2
        radius: 1
        color: Qt.rgba(root.fg.r, root.fg.g, root.fg.b, 0.12)

        Rectangle {
          height: parent.height
          radius: 1
          width: Sampler.swap >= 0 ? parent.width * Math.max(0, Math.min(100, Sampler.swap)) / 100 : 0
          color: swapColor(Sampler.swap)
          Behavior on width { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
        }
      }
    }
  }
}
