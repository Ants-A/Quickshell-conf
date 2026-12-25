import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Services.Pipewire
// Custom made
import qs


Rectangle {
  id: root

  anchors {
    left: parent.left
    top: parent.top
    bottom: parent.bottom
  }
  implicitWidth: GlobalSize.barLeftWidth   
  color: "transparent" 
  topRightRadius: GlobalSize.barEdgeRadius


  PopupWindow {
    anchor.window: rootWindow
    anchor.rect.x: root.x
    anchor.rect.y: root.y
    visible: true
    color: "transparent"

    implicitWidth: Math.max(1, root.width)
    implicitHeight: Math.max(1, root.height)

    Shape {
      id: leftShape
      anchors.fill: parent 
      
      preferredRendererType: Shape.CurveRenderer

      ShapePath {
        id: path
        fillColor: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity)
        strokeColor: Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity)

        property real k: Math.max(
          0.5, 
          Math.min(
            1.0, 
            Math.sqrt(2 * (leftShape.height+1) * GlobalSize.barConcaveSoftness / 3) 
            / GlobalSize.barConcaveRadius 
          )
        )

        startX: -1
        startY: 0
        
        PathLine { x: leftShape.width - GlobalSize.barConcaveRadius * GlobalSize.scale; y: 0 }
        PathCubic { 
          x: leftShape.width; y: leftShape.height + 1; 
          control1X: leftShape.width - GlobalSize.barConcaveRadius * path.k; control1Y: 0
          control2X: leftShape.width - GlobalSize.barConcaveRadius * (1 - path.k); control2Y: leftShape.height + 1        
        } 
        PathLine { x: -1; y: leftShape.height + 1 }
        PathLine { x: -1; y: 0 }
      }
    }

    SysPerf {
      id: sysPerf
    }
  }  
}
