import Quickshell
import QtQuick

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

    Text {
      id: clockText
      anchors {
        right: parent.right
        verticalCenter: parent.verticalCenter
      }
      text: Qt.formatDateTime(clock.date, "hh|mm dd.MMM")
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
  }
}
