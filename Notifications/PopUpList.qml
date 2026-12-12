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
    screen: modelData
    
    anchors {
      right: true
      bottom: true
      top: true
    }

    color: "transparent"
    implicitWidth: GlobalSize.notWidth + GlobalSize.notRightMargin + 100 //Some extra of spring animation
    implicitHeight: notList.height
    exclusionMode: ExclusionMode.Ignore
    mask: Region { item: maskArea }

    Item {
      id: maskArea
      anchors {
        left: notList.left
        right: notList.right
        bottom: notList.bottom
      }
      height: notList.contentHeight
    }


    ListView {
      id: notList
      model: NotServer.server.trackedNotifications 
      anchors {
        bottom: parent.bottom
        right: parent.right
        top: parent.top
        bottomMargin: GlobalSize.notBottomMargin
        rightMargin: GlobalSize.notRightMargin
      }
      implicitWidth: GlobalSize.notWidth
      clip: false

      verticalLayoutDirection: ListView.BottomToTop
      spacing: GlobalSize.notSpacing

      delegate: Popup {
        id: popUp 
      }

      add: Transition {
        id: addTrans
        PropertyAction { property: "y"; value: addTrans.ViewTransition.destination.y }
        PropertyAction { property: "x"; value: GlobalSize.notWidth }
        SpringAnimation { 
          property: "x" 
          from: GlobalSize.notWidth 
          duration: 120 
          spring: 5
          damping: 0.25
        }
      }
      remove: Transition {
        NumberAnimation { 
          property: "x" 
          to: 500 
          duration: 120 
        }
      }

      displaced: Transition {
        SpringAnimation { 
          properties: "y" 
          duration: 220 
          spring: 8
          damping: 0.25
        }
      }
    }
  }
}
