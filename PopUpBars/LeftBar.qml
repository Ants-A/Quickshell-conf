import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Io
import Quickshell.Wayland
import QtQuick.Controls
import qs


PanelWindow {
  id: root
  required property var modelData
  screen: modelData
  anchors {
    left: true
  }
  implicitWidth: 0
  implicitHeight: 0

  function open() {
    popUp.implicitWidth = GlobalSize.leftBarWidth
    popUp.implicitHeight = GlobalSize.leftBarHeight
  }

  function close () {
    popUp.implicitWidth = GlobalSize.leftBarScanWidth
    popUp.implicitHeight = GlobalSize.leftBarScanHeight
  }
  
  PopupWindow {
    id: popUp
    anchor.window: root
    anchor.rect.x: -GlobalSize.leftBarScanWidth / 2
    anchor.rect.y: -implicitHeight / 2

    implicitHeight: GlobalSize.leftBarScanHeight  
    implicitWidth: GlobalSize.leftBarScanWidth
    color: "transparent"
    visible: true

    Behavior on implicitWidth {
      SpringAnimation { 
        spring: 30
        damping: 1
        epsilon: 0.5
      }
    }
    Behavior on implicitHeight {
      NumberAnimation { 
        duration: 120 
      }
    }

    Shape {
      id: shape
      anchors.fill: parent 
      
      preferredRendererType: Shape.CurveRenderer

      HoverHandler {
        onHoveredChanged: {
          hovered ? root.open() : root.close()
        }
      }

      ShapePath {
        fillColor: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity)
        strokeColor: "transparent"

        startX: 0
        startY: 0

        PathCubic { 
          x: popUp.width - GlobalSize.leftBarScanWidth; y: GlobalSize.leftBarConcaveRadius; 
          control1X: 0; control1Y: GlobalSize.leftBarConcaveRadius/2
          control2X: popUp.width - GlobalSize.leftBarScanWidth; control2Y: GlobalSize.leftBarConcaveRadius/2
        } 
        PathLine { x: popUp.width - GlobalSize.leftBarScanWidth; y: popUp.height - GlobalSize.leftBarConcaveRadius }
        PathCubic { 
          x: 0; y: popUp.height; 
          control1X: popUp.width - GlobalSize.leftBarScanWidth; control1Y: popUp.height - GlobalSize.leftBarConcaveRadius/2
          control2X: 0; control2Y: popUp.height - GlobalSize.leftBarConcaveRadius/2
        } 
        PathLine { x: 0; y: 0 }
      }

      ColumnLayout {
        id: buttonColumn
        anchors {
          fill: parent
          topMargin: GlobalSize.leftBarConcaveRadius
          bottomMargin: GlobalSize.leftBarConcaveRadius
          leftMargin: GlobalSize.leftBarScanWidth
        }
        spacing: GlobalSize.leftBarButtonSpacing
      }
    }
  }
}
