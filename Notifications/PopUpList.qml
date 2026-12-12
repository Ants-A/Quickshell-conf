import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import QtQuick.Layouts
import QtQml.Models
import Quickshell.Io
import Quickshell.Wayland

import qs

Variants{
  model: Quickshell.screens

  PanelWindow {
    id: root
    required property var modelData

    anchors {
      right: true
      bottom: true
      top: true
    }

    color: "transparent"
    screen: modelData
    implicitWidth: GlobalSize.notWidth + GlobalSize.notRightMargin
    implicitHeight: notList.height
    exclusionMode: ExclusionMode.Ignore
    mask: Region { item: notList }

    ListView {
      id: notList
      model: NotServer.server.trackedNotifications 
      anchors {
        bottom: parent.bottom
        right: parent.right
        bottomMargin: GlobalSize.notBottomMargin
        rightMargin: GlobalSize.notRightMargin
      }
      implicitWidth: GlobalSize.notWidth
      implicitHeight: contentHeight + GlobalSize.notBottomMargin
      clip: false

      verticalLayoutDirection: ListView.BottomToTop
      spacing: GlobalSize.notSpacing

      delegate: Popup {
        id: popUp 
      }

      add: Transition {
        NumberAnimation { properties: "x,y"; from: 100; duration: 120 }
      }

      addDisplaced: Transition {
        NumberAnimation { properties: "x,y"; duration: 220 }
      }

      removeDisplaced: Transition {
        NumberAnimation { properties: "x,y"; duration: 220 }
      }
    }
  }
}
