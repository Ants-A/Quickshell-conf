import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import QtQuick.Layouts
import QtQml.Models
import Quickshell.Io
import Quickshell.Wayland

import qs

PanelWindow {
  id: root

  anchors {
    right: true
    bottom: true
    top: true
  }

  color: "transparent"
  implicitWidth: GlobalSize.notWidth + GlobalSize.notRightMargin
  exclusionMode: ExclusionMode.Ignore

  ListView {
    model: NotServer.server.trackedNotifications 
    anchors {
      top: parent.top
      bottom: parent.bottom
      right: parent.right
      bottomMargin: GlobalSize.notBottomMargin
      rightMargin: GlobalSize.notRightMargin
    }
    implicitWidth: GlobalSize.notWidth
    clip: false

    verticalLayoutDirection: ListView.BottomToTop
    spacing: GlobalSize.notSpacing

    delegate: Popup {
       
    }
  }
}
