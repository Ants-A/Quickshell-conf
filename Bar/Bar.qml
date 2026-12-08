import Quickshell
import QtQuick
import QtQuick.Shapes 1.12
// Custom made
import qs

Rectangle {
  id: root

  anchors.fill: parent
  color: "transparent"

  SystemClock { 
    id: clock
    precision: SystemClock.Minutes
  }

  Rectangle {
    id: right

    anchors {
      right: root.right
      top: root.top
      bottom: root.bottom
    }
    implicitWidth: GlobalSize.barRightWidth   
    color: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity) 
    topLeftRadius: GlobalSize.barEdgeRadius

    Text { // The clock 
      id: clockText
      anchors {
        right: parent.right
        verticalCenter: parent.verticalCenter
        rightMargin: GlobalSize.barContentMarginScreen
      }
      text: Qt.formatDateTime(clock.date, "hh mm   dd MMM")
      horizontalAlignment: Text.AlignRight
      verticalAlignment: Text.AlignHCenter
      font.pixelSize: GlobalSize.clockFont
      font.bold: true
      color: Colors.primary
    }
  }



  Rectangle {
    id: left

    anchors {
      left: root.left
      top: root.top
      bottom: root.bottom
    }
    implicitWidth: GlobalSize.barLeftWidth   
    color: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity) 
    topRightRadius: GlobalSize.barEdgeRadius
  }
}
