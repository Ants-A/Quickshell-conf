import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Services.Pipewire
// Custom made
import qs

Rectangle {
  id: root

  property PanelWindow rootWindow

  anchors.fill: parent
  color: Qt.alpha(Colors.background_dark, GlobalSize.barFillOpacity)

  SystemClock { 
    id: clock
    precision: SystemClock.Minutes
  }
  PwObjectTracker {
    objects: [ Pipewire.defaultAudioSink ]
  }

  Rectangle {
    id: right

    anchors {
      right: root.right
      top: root.top
      bottom: root.bottom
    }
    implicitWidth: GlobalSize.barRightWidth   
    color: "transparent" 

    Shape {
      id: rightShape
      anchors.fill: parent 
      
      preferredRendererType: Shape.CurveRenderer

      ShapePath {
        fillColor: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity)
        strokeColor: Qt.alpha(Colors.primary, GlobalSize.barBackOpacity)


        startX: rightShape.width
        startY: 0
        
        PathLine { x: GlobalSize.barConcaveRadius * GlobalSize.scale; y: 0 }
        PathCubic { 
          x: 0; y: rightShape.height; 
          control1X: GlobalSize.barConcaveRadius/2  * GlobalSize.scale; control1Y: 0
          control2X: GlobalSize.barConcaveRadius/2  * GlobalSize.scale; control2Y: rightShape.height
        } 
        PathLine { x: rightShape.width; y: rightShape.height }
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



  Rectangle {
    id: left

    anchors {
      left: root.left
      top: root.top
      bottom: root.bottom
    }
    implicitWidth: GlobalSize.barLeftWidth   
    color: "transparent" 
    topRightRadius: GlobalSize.barEdgeRadius
    
    Shape {
      id: leftShape
      anchors.fill: parent 
      
      preferredRendererType: Shape.CurveRenderer

      ShapePath {
        fillColor: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity)
        strokeColor: Qt.alpha(Colors.primary, GlobalSize.barBackOpacity)

        startX: -1
        startY: 0
        
        PathLine { x: leftShape.width - GlobalSize.barConcaveRadius * GlobalSize.scale; y: 0 }
        PathCubic { 
          x: leftShape.width; y: leftShape.height; 
          control1X: leftShape.width - GlobalSize.barConcaveRadius/2 * GlobalSize.scale; control1Y: 0
          control2X: leftShape.width - GlobalSize.barConcaveRadius/2 * GlobalSize.scale; control2Y: leftShape.height
        } 
        PathLine { x: -1; y: rightShape.height }
        PathLine { x: -1; y: 0 }
      }
    }

    SysPerf {
      id: sysPerf
    }
  }

  MediaControls {
    anchor.window: root.rootWindow
    anchor.rect.x: (root.rootWindow.width - GlobalSize.mediaWidth) / 2
    anchor.rect.y: root.rootWindow.height
  }

  PopupWindow {
    anchor.window: root.rootWindow
    anchor.rect.x: left.width
    anchor.rect.y: root.rootWindow.height
    implicitWidth: Math.max(1, right.x - left.width) 
    implicitHeight: Math.max(1, root.height) 
    visible: true
    color: "transparent"
    mask: Region {}

    Visualizer {
      anchors.fill: parent  
    }
  }
}
