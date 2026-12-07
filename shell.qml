//@ pragma UseQApplication
import Quickshell // for PanelWindow
import QtQuick // for Text
import Quickshell.Io
import Quickshell.Wayland
import "./Bar"
import "./Lock"
import "./PopUps"
import "./Notifications"

ShellRoot {
  id: toplevel

  LockScreen {
    id: lock
  }
  
  IpcHandler {
    target: "lock"
    function lock(): void {lock.locked = true;}
  }

  NetworkStatus { id: networkService }

  Variants {
    model: Quickshell.screens
    
    PanelWindow {
      WlrLayershell.layer: WlrLayer.Top
      anchors {
        bottom: true
        left: true
        right: true
      }
      property real uiScale: UiScale.factor(width)
      margins {
        bottom: 2 * uiScale
        left: 3 * uiScale
        right: 3 * uiScale
      }
      WlrLayershell.namespace: "qs-bar"
      required property var modelData
      screen: modelData
      implicitHeight: 52 * uiScale
      color: "transparent"
      
      Bar {
        id: bar
        networkStatus: networkService
        notServer: notserver
      }
    }
  }

  VolumeOSD {
    id: volumeBox
  }


  BrightnessOSD {
    id: brightnessBox
  }

  NotServer {
    id: notserver
  }


  Variants {
    model: Quickshell.screens
    CenterControl {
      id: centercontrol
      networkStatus: networkService
      notServer: notserver
      required property var modelData
      screen: modelData
    }
  }
}
