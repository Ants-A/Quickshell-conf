import QtQuick
import Quickshell
import qs

Rectangle {
  id: root

  property real visOpacity: GlobalSize.visOpacity

  color: "transparent"

  Row {
    anchors.fill: parent
    spacing: GlobalSize.visSpacing

    Repeater {
      model: Cava.barLevels
      
      Item {
        implicitWidth:  (parent.width - (parent.spacing * (Cava.barCount - 1))) / Cava.barCount
        implicitHeight: parent.height

        Rectangle {
          anchors.bottom: parent.bottom
          implicitWidth: parent.width
          implicitHeight: Math.max(GlobalSize.visMinHeight, parent.height * modelData)
          radius: GlobalSize.visRadius
          color: Qt.alpha(Colors.primary, root.visOpacity) 
          
          Behavior on height {
            NumberAnimation {
              duration: 50
              easing.type: Easing.OutQuad
            }
          }
        }
      }
    }
  }
}
