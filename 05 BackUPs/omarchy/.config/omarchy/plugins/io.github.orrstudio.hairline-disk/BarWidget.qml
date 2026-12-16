import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.orrstudio.hairline-disk"

  readonly property color fg: bar ? bar.barForeground : Commons.Color.foreground
  readonly property color dim: Qt.rgba(fg.r, fg.g, fg.b, 0.55)
  readonly property color hot: Commons.Color.urgent
  readonly property color gauge: Commons.Color.accent
  readonly property string family: bar ? bar.fontFamily : Style.font.family
  readonly property int size: Style.font.bodySmall

  Component.onCompleted: {
    Sampler.start(
      setting("interval", 2000),
      setting("warnTemp", 50),
      setting("critTemp", 70)
    )
  }

  implicitWidth: line.implicitWidth + Style.space(4)
  implicitHeight: barSize

  function tempColor(temp) {
    if (temp < 0) return root.dim
    if (temp >= Sampler.critTemp) return root.hot
    if (temp >= Sampler.warnTemp) return root.gauge
    return root.dim
  }

  Row {
    id: line
    spacing: Style.space(2)
    anchors.verticalCenter: parent.verticalCenter

    Image {
      source: "SSD.png"
      width: 14
      height: 14
      fillMode: Image.PreserveAspectFit
    }

    Text {
      horizontalAlignment: Text.AlignRight
      text: Sampler.disk0Temp >= 0 ? Sampler.disk0Temp + "°" : "–°"
      color: tempColor(Sampler.disk0Temp)
      font.family: root.family
      font.pixelSize: root.size
    }

    Text {
      horizontalAlignment: Text.AlignRight
      text: Sampler.disk1Temp >= 0 ? Sampler.disk1Temp + "°" : "–°"
      color: tempColor(Sampler.disk1Temp)
      font.family: root.family
      font.pixelSize: root.size
    }
  }
}
