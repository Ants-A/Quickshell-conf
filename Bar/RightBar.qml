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
  property real baseHeight: height
  property real curConcave: GlobalSize.barConcaveRadius
  Behavior on curConcave {
    SpringAnimation { 
      spring: 8
      damping: 1
      epsilon: 0.5
    }
  }

  function open() {
    rightShape.height = GlobalSize.barRightFullHeight
    root.curConcave = GlobalSize.barFullConcaveRadius
  }

  function close () {
    rightShape.height = baseHeight 
    root.curConcave = GlobalSize.barConcaveRadius
  }

  anchors {
    right: parent.right
    top: parent.top
    bottom: parent.bottom
  }
  implicitWidth: GlobalSize.barRightWidth   
  color: "transparent" 
  
  PopupWindow {
    id: popUp
    anchor.window: rootWindow
    anchor.rect.x: root.x
    anchor.rect.y: root.y
    visible: true
    color: "transparent"
    mask: Region { item: rightShape }

    implicitWidth: Math.max(1, root.width)
    implicitHeight: GlobalSize.barRightFullHeight

    HoverHandler {
      onHoveredChanged: {
        hovered ? root.open() : root.close()
      }
    }

    Shape {
      id: rightShape
      anchors{
        bottom: parent.bottom
        right: parent.right
        left: parent.left
      }

      height: root.baseHeight

      Behavior on height {
        SpringAnimation { 
          spring: 20
          damping: 1
          epsilon: 0.5
        }
      }
      
      preferredRendererType: Shape.CurveRenderer

      ShapePath {
        id: path
        fillColor: Qt.alpha(Colors.background_dark, GlobalSize.barBackOpacity)
        strokeColor: Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity)

        property real k: Math.max(
          0.5, 
          Math.min(
            1.0, 
            Math.sqrt(2 * (rightShape.height+1) * GlobalSize.barConcaveSoftness / 3) 
            / root.curConcave 
          )
        )

        startX: rightShape.width
        startY: 0
        
        PathLine { x: root.curConcave; y: 0 }
        PathCubic { 
          x: 0; y: rightShape.height + 1; 
          control1X: root.curConcave * (1 - path.k); control1Y: 0
          control2X: root.curConcave * path.k; control2Y: rightShape.height + 1
        } 
        PathLine { x: rightShape.width; y: rightShape.height + 1 }
        PathLine { x: rightShape.width; y: 0 }
      }

      Rectangle {
        anchors {
          right: parent.right
          bottom: parent.bottom
          rightMargin: GlobalSize.barRightContentRightMargin
          bottomMargin: root.baseHeight + GlobalSize.barRightContentBottomMargin
        }
        property real heightMult: (rightShape.height - root.baseHeight - anchors.bottomMargin) / (GlobalSize.barRightFullHeight - root.baseHeight)
        width: GlobalSize.barRightContentWidth
        height: GlobalSize.barRightContentHeight * heightMult 
        radius: GlobalSize.barRightContentRadius
        color: Qt.alpha(Colors.background_dark, GlobalSize.barRightContentBackgroundOpacity)
        border.color: Colors.primary_container
        border.width: GlobalSize.barRightContentBorderWidth

        ColumnLayout {
          anchors.fill: parent
        }
      }
    }

    RowLayout { //Bottom icons
      id: rightRow
      anchors {
        bottom: parent.bottom
        left: parent.left
        right: parent.right
      }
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


