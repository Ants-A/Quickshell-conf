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
}
