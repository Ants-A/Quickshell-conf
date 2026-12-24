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
    right: true
  }
  implicitWidth: 0
  implicitHeight: 0
  color: "transparent"

  function open() {
    popUp.implicitWidth = GlobalSize.rightBarWidth
    popUp.implicitHeight = GlobalSize.rightBarHeight
  }

  function close () {
    popUp.implicitWidth = GlobalSize.rightBarScanWidth
    popUp.implicitHeight = GlobalSize.rightBarScanHeight
  }
  
  PopupWindow {
    id: popUp
    anchor.window: root
    anchor.rect.x: -GlobalSize.rightBarScanWidth / 2
    anchor.rect.y: -implicitHeight / 2

    implicitHeight: GlobalSize.rightBarScanHeight  
    implicitWidth: GlobalSize.rightBarScanWidth
    color: "transparent"
    visible: true

    Behavior on implicitWidth {
      SpringAnimation { 
        spring: 30
        damping: 1
        epsilon: 0.5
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
        id: path
        fillColor: Qt.alpha(Colors.background_dark, GlobalSize.popupBackOpacity)
        strokeColor: Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity)

        property real k: Math.max(
          0.5, 
          Math.min(
            1.0, 
            Math.sqrt(2 * (shape.height) * GlobalSize.rightBarConcaveSoftness / 3) 
            / GlobalSize.rightBarConcaveRadius 
          )
        )

        startX: popUp.width
        startY: 0

        PathCubic { 
          x: GlobalSize.rightBarScanWidth; y: GlobalSize.rightBarConcaveRadius; 
          control1X: popUp.width; control1Y: GlobalSize.rightBarConcaveRadius * path.k
          control2X: GlobalSize.rightBarScanWidth; control2Y: GlobalSize.rightBarConcaveRadius * (1 - path.k)
        } 
        PathLine { x: GlobalSize.rightBarScanWidth; y: popUp.height - GlobalSize.rightBarConcaveRadius }
        PathCubic { 
          x: popUp.width; y: popUp.height; 
          control1X: GlobalSize.rightBarScanWidth; control1Y: popUp.height - GlobalSize.rightBarConcaveRadius * (1 - path.k)
          control2X: popUp.width; control2Y: popUp.height - GlobalSize.rightBarConcaveRadius * path.k
        } 
        PathLine { x: popUp.width; y: 0 }
      }
      ColumnLayout {
        id: buttonColumn
        anchors {
          fill: parent
          topMargin: GlobalSize.rightBarConcaveRadius
          bottomMargin: GlobalSize.rightBarConcaveRadius
          leftMargin: GlobalSize.rightBarScanWidth
        }
        spacing: GlobalSize.rightBarButtonSpacing

        RightButton {
          _text: "⏻ "
          command: "poweroff"
        }
        RightButton {
          _text: "󰖔 "
          command: "systemctl sleep"
        }
        Image {
          id: icon
          fillMode: Image.PreserveAspectFit
          Layout.preferredHeight: GlobalSize.rightBarIconSize
          Layout.fillWidth: true
          Layout.leftMargin: GlobalSize.rightBarButtonXMargins
          Layout.rightMargin: GlobalSize.rightBarButtonXMargins

          source: "/home/ant/.config/quickshell/assets/Raven.webp"
          asynchronous: true
        }
        RightButton {
          _text: ""
          command: "reboot"
        }
        RightButton {
          _text: "󰌾"
          command: "qs ipc call lock lock"
        }
      }
    }
  }
}
