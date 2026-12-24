import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import QtQuick.Controls
import qs

Rectangle {
  id: root

  required property var rootWindow

  anchors {
    right: parent.right
    top: parent.top
    bottom: parent.bottom
  }
  implicitWidth: GlobalSize.barRightWidth   
  color: "transparent" 
  
  PopupWindow {
    anchor.window: rootWindow
    anchor.rect.x: root.x
    anchor.rect.y: root.y
    visible: true
    color: "transparent"

    implicitWidth: root.width
    implicitHeight: root.height

    Shape {
      id: rightShape
      anchors.fill: parent 
      
      preferredRendererType: Shape.CurveRenderer

      ShapePath {
        fillColor: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity)
        strokeColor: Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity)


        startX: rightShape.width
        startY: 0
        
        PathLine { x: GlobalSize.barConcaveRadius * GlobalSize.scale; y: 0 }
        PathCubic { 
          x: 0; y: rightShape.height + 1; 
          control1X: GlobalSize.barConcaveRadius/2  * GlobalSize.scale; control1Y: 0
          control2X: GlobalSize.barConcaveRadius/2  * GlobalSize.scale; control2Y: rightShape.height + 1
        } 
        PathLine { x: rightShape.width; y: rightShape.height + 1 }
        PathLine { x: rightShape.width; y: 0 }
      }
    }

    RowLayout{
      id: rightRow
      anchors.fill: parent
      spacing: 12

      Item { //Just to push stuff to the right
        Layout.fillWidth: true
      }

      Text {
        id: muteIcon
        Layout.bottomMargin: (GlobalSize.barHeight - contentHeight) / 2
        Layout.topMargin: (GlobalSize.barHeight - contentHeight) / 2

        text: "󰖁"
        font.pixelSize: 20
        font.bold: true
        color: Colors.primary
        visible: Pipewire.defaultAudioSink?.audio.muted ?? false
      }

      Battery {
        id: battery
        Layout.bottomMargin: (GlobalSize.barHeight - GlobalSize.batteryHeight) / 2
        Layout.topMargin: (GlobalSize.barHeight - GlobalSize.batteryHeight) / 2
      }

      Text { // The clock and date
        id: clockText
        Layout.bottomMargin: (GlobalSize.barHeight - contentHeight) / 2
        Layout.topMargin: (GlobalSize.barHeight - contentHeight) / 2
        text: Qt.formatDateTime(clock.date, "hh:mm   dd MMM")
        horizontalAlignment: Text.AlignRight
        verticalAlignment: Text.AlignHCenter
        font.pixelSize: GlobalSize.clockFont
        font.bold: true
        color: Colors.primary
      }

      NetWorkIcon {
        Layout.rightMargin: GlobalSize.barContentMarginScreen 
      }
    } 
  }
}


