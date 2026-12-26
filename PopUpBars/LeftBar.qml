import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import QtQuick.Controls
import qs

PanelWindow {
  id: root
  required property var modelData

  property var device: ""
  property var curBrightness: 100
  property var maxBrightness
  property bool hovering: false

  property PwNodeAudio audio: Pipewire.defaultAudioSink.audio

  screen: modelData
  anchors {
    left: true
  }
  implicitWidth: 0
  implicitHeight: 0
  color: "transparent"

  function open() {
    hoverShape.width = GlobalSize.leftBarWidth
    popUp.implicitHeight = GlobalSize.leftBarHeight
    brightnessShape.visible = false
    volumeShape.visible = false
    brightnessSlider.visible = true
    volumeSlider.visible = true
    brightnessText.visible = true
    volumeText.visible = true
    root.hovering = true
    closeTimer.stop()
  }

  function brightOpen() {
    brightnessShape.width = GlobalSize.leftBarWidth
    popUp.implicitHeight = GlobalSize.leftBarHeight
    brightnessShape.visible = true
    volumeShape.visible = false
    brightnessSlider.visible = true
    volumeSlider.visible = false
    brightnessText.visible = true
    volumeText.visible = false
    closeTimer.restart()
  }

  function volumeOpen() {
    volumeShape.width = GlobalSize.leftBarWidth
    popUp.implicitHeight = GlobalSize.leftBarHeight
    brightnessShape.visible = false
    volumeShape.visible = true
    brightnessSlider.visible = false
    volumeSlider.visible = true
    brightnessText.visible = false
    volumeText.visible = true
    closeTimer.restart()
  }

  function close() {
    volumeShape.width = GlobalSize.leftBarScanWidth
    brightnessShape.width = GlobalSize.leftBarScanWidth
    hoverShape.width = GlobalSize.leftBarScanWidth
    popUp.implicitHeight = GlobalSize.leftBarScanHeight
    closeAnim.restart()
  }

  function changeBrightness(value) {
    Quickshell.execDetached(["brightnessctl", "-c", "backlight", "set", `${value}%`])
  }
  
  Process {
    id: curDevice
    command: ["ls", "/sys/class/backlight/"]
    running: true
    stdout: StdioCollector {
      onStreamFinished: root.device = `/sys/class/backlight/${text.trim()}`
    }
  }

  FileView {
    id: curBright
    path: root.device + "/brightness"
    watchChanges: true
    onFileChanged: {
      reload()
      if (!root.hovering) {
        brightOpen()
      }
    }
    onLoaded: {
      root.curBrightness = Math.round( parseInt(text()) / root.maxBrightness  * 100)
    } 
  }

  FileView {
    id: maxiBright
    path: root.device + "/max_brightness"
    onLoaded: {
      root.maxBrightness = parseInt(text())
    }
  }

  PwObjectTracker {
    objects: [audio]
  }
  Connections {
    target: audio
    function onVolumeChanged() {
      if (!root.hovering){
        volumeOpen()
      } 
    }
  }
  
  PopupWindow {
    id: popUp
    anchor.window: root
    anchor.rect.x: -GlobalSize.leftBarScanWidth / 2
    anchor.rect.y: -implicitHeight / 2

    implicitHeight: GlobalSize.leftBarScanHeight  
    implicitWidth: GlobalSize.leftBarWidth
    color: "transparent"
    visible: true
    mask: Region{ item: parentContainer }

    Item {
      id: parentContainer
      anchors{
        left: parent.left
        top: parent.top
        bottom: parent.bottom
      }
      width: Math.max(hoverShape.width, brightnessShape.width, volumeShape.width) 

      HoverHandler {
        onHoveredChanged: {
          hovered ? root.open() : root.close()
        }
      }

      Shape {
        id: brightnessShape
        anchors {
          top: parent.top
          bottom: parent.bottom
          left: parent.left
        } 
        width: GlobalSize.leftBarScanWidth 
        visible: false
        
        preferredRendererType: Shape.CurveRenderer

        Behavior on width {
          SpringAnimation { 
            spring: 20
            damping: 1
            epsilon: 0.5
          }
        }

        ShapePath {
          fillColor: Qt.alpha(Colors.background_dark, GlobalSize.popupBackOpacity)
          strokeColor: Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity)

          startX: -1
          startY: 0

          PathCubic { 
            x: brightnessShape.width - GlobalSize.leftBarScanWidth; y: GlobalSize.leftBarConcaveRadius; 
            control1X: -1; control1Y: GlobalSize.leftBarConcaveRadius/2
            control2X: brightnessShape.width - GlobalSize.leftBarScanWidth; control2Y: GlobalSize.leftBarConcaveRadius/2
          } 
          PathLine { x: brightnessShape.width - GlobalSize.leftBarScanWidth; y: popUp.height/2 - GlobalSize.leftBarConcaveRadius }
          PathCubic { 
            x: -1; y: brightnessShape.height/2; 
            control1X: brightnessShape.width - GlobalSize.leftBarScanWidth; control1Y: popUp.height/2 - GlobalSize.leftBarConcaveRadius/2
            control2X: -1; control2Y: brightnessShape.height/2 - GlobalSize.leftBarConcaveRadius/2
          } 
          PathLine { x: -1; y: 0 }
        }
      }
      Shape {
        id: volumeShape
        anchors {
          top: parent.top
          bottom: parent.bottom
          left: parent.left
        } 
        width: GlobalSize.leftBarScanWidth 
        visible: false
        
        preferredRendererType: Shape.CurveRenderer

        Behavior on width {
          SpringAnimation { 
            spring: 20
            damping: 1
            epsilon: 0.5
          }
        }

        ShapePath {
          fillColor: Qt.alpha(Colors.background_dark, GlobalSize.popupBackOpacity)
          strokeColor: Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity)

          startX: -1
          startY: volumeShape.height/2

          PathCubic { 
            x: volumeShape.width - GlobalSize.leftBarScanWidth; y: popUp.height/2 + GlobalSize.leftBarConcaveRadius; 
            control1X: -1; control1Y: volumeShape.height/2 + GlobalSize.leftBarConcaveRadius/2
            control2X: volumeShape.width - GlobalSize.leftBarScanWidth; control2Y: popUp.height/2 + GlobalSize.leftBarConcaveRadius/2
          } 
          PathLine { x: volumeShape.width - GlobalSize.leftBarScanWidth; y: popUp.height - GlobalSize.leftBarConcaveRadius }
          PathCubic { 
            x: -1; y: volumeShape.height; 
            control1X: volumeShape.width - GlobalSize.leftBarScanWidth; control1Y: popUp.height - GlobalSize.leftBarConcaveRadius/2
            control2X: -1; control2Y: volumeShape.height - GlobalSize.leftBarConcaveRadius/2
          } 
          PathLine { x: -1; y: 0 }
        }
      }

      Shape {
        id: hoverShape
        anchors {
          top: parent.top
          bottom: parent.bottom
          left: parent.left
        } 
        width: GlobalSize.leftBarScanWidth 
   
        preferredRendererType: Shape.CurveRenderer

        Behavior on width {
          SpringAnimation { 
            spring: 20
            damping: 1
            epsilon: 0.5
          }
        }

        ShapePath {
          fillColor: root.hovering ? Qt.alpha(Colors.background_dark, GlobalSize.popupBackOpacity) : "transparent"
          strokeColor: root.hovering ? Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity) : "transparent"

          startX: -1
          startY: 0

          PathCubic { 
            x: hoverShape.width - GlobalSize.leftBarScanWidth; y: GlobalSize.leftBarConcaveRadius; 
            control1X: 0; control1Y: GlobalSize.leftBarConcaveRadius/2
            control2X: hoverShape.width - GlobalSize.leftBarScanWidth; control2Y: GlobalSize.leftBarConcaveRadius/2
          } 
          PathLine { x: hoverShape.width - GlobalSize.leftBarScanWidth; y: popUp.height - GlobalSize.leftBarConcaveRadius }
          PathCubic { 
            x: -1; y: hoverShape.height; 
            control1X: hoverShape.width - GlobalSize.leftBarScanWidth; control1Y: popUp.height - GlobalSize.leftBarConcaveRadius/2
            control2X: -1; control2Y: hoverShape.height - GlobalSize.leftBarConcaveRadius/2
          } 
          PathLine { x: -1; y: 0 }
        }
      }
      ColumnLayout {
        id: brightnessColumn
        anchors {
          top: parent.top
          bottom: parent.bottom
          left: parent.left
          right: brightnessShape.visible ? brightnessShape.right : hoverShape.right
          topMargin: GlobalSize.leftBarConcaveRadius
          bottomMargin: GlobalSize.leftBarConcaveRadius + popUp.height/2
          leftMargin: GlobalSize.leftBarScanWidth
          rightMargin: GlobalSize.leftBarScanWidth
        }
        clip: true
        spacing: GlobalSize.leftBarButtonSpacing

        Text {
          id: brightnessText
          Layout.fillHeight: true
          Layout.alignment: Qt.AlignHCenter
          text: ""
          font.pixelSize: GlobalSize.leftBarFontSize
          color: Colors.primary
          visible: false
        }

        Slider {
          id: brightnessSlider
          Layout.alignment: Qt.AlignHCenter
          from: 0
          value: root.curBrightness
          to: 100
          orientation: Qt.Vertical
          snapMode: Slider.SnapAlways
          stepSize: 5
          implicitWidth: GlobalSize.leftSliderWidth
          implicitHeight: GlobalSize.leftSliderHeight
          visible: false
          onMoved: {
            root.changeBrightness(value)
          }
          background: Rectangle {
            x: brightnessSlider.leftPadding + (brightnessSlider.availableWidth - width) / 2
            y: brightnessSlider.topPadding
            implicitWidth: GlobalSize.leftSliderWidth
            implicitHeight: brightnessSlider.availableHeight
            radius: width / 2
            color: Colors.on_primary

            Rectangle {
              y: brightnessSlider.visualPosition * parent.height
              implicitWidth: parent.width
              implicitHeight: brightnessSlider.position * parent.height
              radius: width / 2
              color: Colors.primary
            }
          }
          handle: Rectangle {
            implicitWidth: GlobalSize.leftSliderHandleSize
            implicitHeight: GlobalSize.leftSliderHandleSize
            radius: GlobalSize.leftSliderHandleRadius
            color: Colors.primary

            x: brightnessSlider.leftPadding + (brightnessSlider.availableWidth - width) / 2
            y: brightnessSlider.topPadding + brightnessSlider.visualPosition * (brightnessSlider.availableHeight - height)
          }
        }
      }
      ColumnLayout {
        id: volumeColumn
        anchors {
          top: parent.top
          bottom: parent.bottom
          left: parent.left
          right: volumeShape.visible ? volumeShape.right : hoverShape.right
          topMargin: GlobalSize.leftBarConcaveRadius + popUp.height/2
          bottomMargin: GlobalSize.leftBarConcaveRadius
          leftMargin: GlobalSize.leftBarScanWidth
          rightMargin: GlobalSize.leftBarScanWidth
        }
        clip: true
        spacing: GlobalSize.leftBarButtonSpacing

        Text {
          id: volumeText
          Layout.fillHeight: true
          Layout.alignment: Qt.AlignHCenter
          text: root.audio.muted ? "󰖁" : "󰕾"
          font.pixelSize: GlobalSize.leftBarFontSize
          color: Colors.primary
          visible: false
        }

        Slider {
          id: volumeSlider
          Layout.alignment: Qt.AlignHCenter
          from: 0
          value: root.audio.volume * 100
          to: 100
          orientation: Qt.Vertical
          snapMode: Slider.SnapAlways
          stepSize: 5
          implicitWidth: GlobalSize.leftSliderWidth
          implicitHeight: GlobalSize.leftSliderHeight
          visible: false
          onMoved: {
            root.audio.volume = value / 100
          }
          background: Rectangle {
            x: volumeSlider.leftPadding + (volumeSlider.availableWidth - width) / 2
            y: volumeSlider.topPadding
            implicitWidth: GlobalSize.leftSliderWidth
            implicitHeight: volumeSlider.availableHeight
            radius: width / 2
            color: Colors.on_primary

            Rectangle {
              y: volumeSlider.visualPosition * parent.height
              implicitWidth: parent.width
              implicitHeight: volumeSlider.position * parent.height
              radius: width / 2
              color: root.audio.muted ? Colors.background : Colors.primary
            }
          }
          handle: Rectangle {
            implicitWidth: GlobalSize.leftSliderHandleSize
            implicitHeight: GlobalSize.leftSliderHandleSize
            radius: GlobalSize.leftSliderHandleRadius
            color: Colors.primary

            x: volumeSlider.leftPadding + (volumeSlider.availableWidth - width) / 2
            y: volumeSlider.topPadding + volumeSlider.visualPosition * (volumeSlider.availableHeight - height)
          }
        }
      }

    }
  }
  Timer {
    id: closeTimer
    interval: 3000
    repeat: false
    onTriggered: {
      closeTimer.running = false
      close()
    }
  }
  Timer {
    id: closeAnim //Can't get it to work any other way    
    interval: 200
    repeat: false
    onTriggered: {
      root.hovering = false
    }
  }
}
