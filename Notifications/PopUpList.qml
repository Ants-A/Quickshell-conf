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
  implicitWidth: GlobalSize.notWidth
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
    implicitWidth: parent.width
    clip: false

    verticalLayoutDirection: ListView.BottomToTop
    spacing: GlobalSize.notSpacing

    delegate: Popup {
       
    }
  }
}
