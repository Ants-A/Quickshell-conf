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
  
  RightBar {
    id: right
    rootWindow: root.rootWindow
  }

  LeftBar {
    id: left
  }

  MediaControls {
    anchor.window: root.rootWindow
    anchor.rect.x: (root.rootWindow.width - GlobalSize.mediaWidth) / 2
    anchor.rect.y: root.rootWindow.height
  }

  PopupWindow {
    anchor.window: root.rootWindow
    anchor.rect.x: left.width - GlobalSize.visBarOvershoot
    anchor.rect.y: root.rootWindow.height
    implicitWidth: Math.max(1, right.x - left.width + GlobalSize.visBarOvershoot*2) 
    implicitHeight: Math.max(1, root.height) 
    visible: true
    color: "transparent"
    mask: Region {}

    Visualizer {
      anchors.fill: parent  
    }
  }
}
