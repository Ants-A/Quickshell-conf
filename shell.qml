//@ pragma UseQApplication
import Quickshell // for PanelWindow
import QtQuick // for Text
import Quickshell.Io
import Quickshell.Wayland
import "./Bar"
import "./Lock"
import "./Popups"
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

  Variants {
    model: Quickshell.screens
    
    PanelWindow {
      anchors {
        bottom: true
        left: true
        right: true
      }
      WlrLayershell.layer: WlrLayer.Top
      WlrLayershell.namespace: "qs-bar"
      required property var modelData
      screen: modelData
      implicitHeight: GlobalSize.barHeight
      color: "transparent"
      
      Bar {
        id: bar
      }
    }
  }

  Variants {
    model: Quickshell.screens

    PopUpList {
      id: popUpList
    }
  }
}
