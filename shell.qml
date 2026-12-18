//@ pragma UseQApplication
import Quickshell // for PanelWindow
import QtQuick // for Text
import Quickshell.Io
import Quickshell.Wayland
import "./Bar"
import "./Lock"
import "./Popups"
import "./Notifications"
import "./PopUpBars"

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
      id: panel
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
        rootWindow: panel
      }
    }
  }

  Variants { //Notification list
    model: Quickshell.screens

    PopUpList {
      id: popUpList
    }
  }
  Variants { //Right bar
    model: Quickshell.screens

    RightBar {
      id: rightBar
    }
  }
  Variants { //Left bar
    model: Quickshell.screens

    LeftBar {
      id: leftBar
    }
  }
}
