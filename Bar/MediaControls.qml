import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Services.Pipewire
import qs

PopupWindow {
  id: root
  implicitHeight: GlobalSize.mediaScanHeight  
  implicitWidth: GlobalSize.mediaWidth
  color: "transparent"
  visible: true
   
  function open() {
    root.implicitHeight = GlobalSize.mediaHeight
  }

  function close () {
    root.implicitHeight = GlobalSize.mediaScanHeight
  }

  Behavior on implicitHeight {
    SpringAnimation { 
      spring: 30
      damping: 1
      epsilon: 0.5
    }
  }


  Shape {
    id: shape
    anchors.fill: parent 
    
    HoverHandler {
      onHoveredChanged: {
        hovered ? root.open() : root.close()
      }
    }
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      fillColor: Qt.alpha(Colors.background_dark, GlobalSize.popupBackOpacity)
      strokeColor: "transparent"

      startX: 0
      startY: root.height

      PathCubic { 
        x: GlobalSize.mediaConcaveRadius; y: GlobalSize.mediaScanHeight; 
        control1X: GlobalSize.mediaConcaveRadius/2; control1Y: root.height
        control2X: GlobalSize.mediaConcaveRadius/2; control2Y: GlobalSize.mediaScanHeight
      } 
      PathLine { x: root.width - GlobalSize.mediaConcaveRadius; y: GlobalSize.mediaScanHeight }
      PathCubic { 
        x: root.width; y: root.height; 
        control1X: root.width - GlobalSize.mediaConcaveRadius/2; control1Y: GlobalSize.mediaScanHeight
        control2X: root.width - GlobalSize.mediaConcaveRadius/2; control2Y: root.height
      } 
      PathLine { x: 0; y: root.height }
    }
  }
}
