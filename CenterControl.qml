import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts
import QtQml.Models
import "./Notifications"
import "./CenterControl/"

PanelWindow {
  id: centerWindow
  readonly property real uiScale: UiScale.factor(screen ? screen.width : 0)
  property bool centerOpen: CenterIpcHandler.open
  property real panelOffset: centerOpen ? 0 : implicitWidth
  property var networkStatus
  property var notServer
  WlrLayershell.namespace: "qs-center-control"

  anchors {
    top: true
    bottom: true
    right: true
  }
  margins {
    top: 20 * uiScale
    bottom: 72 * uiScale
    right: 0
  }
  Behavior on panelOffset {
    SpringAnimation {
      id: panelAnimation
      spring: 10
      damping: 0.75
    }
  }
  implicitWidth: 532 * uiScale
  visible: centerOpen || panelAnimation.running || panelOffset < implicitWidth
  color: "transparent"
  exclusionMode: ExclusionMode.Ignore
  mask: Region { item: mainRect }
  BackgroundEffect.blurRegion: Region {
    item: mainRect
    radius: mainRect.radius
  }

  Rectangle {
    id: mainRect
    x: centerWindow.panelOffset
    width: centerWindow.width - 20 * uiScale
    height: centerWindow.height
    color: "#50000000"
    border.width: 2 * uiScale
    border.color: Colors.primary
    radius: 16 * uiScale

      ColumnLayout {
        anchors {
          top: parent.top
          left: parent.left
          right: parent.right
          bottom: parent.bottom
          topMargin: 24 * uiScale
          bottomMargin: 24 * uiScale
          leftMargin: 1 * uiScale
          rightMargin: 1 * uiScale
        }
        spacing: 32 * uiScale

        Wifi { networkStatus: centerWindow.networkStatus }
        Bluetooth {}

        Rectangle { // notification history
          id: nothistory
          Layout.fillWidth: true
          Layout.fillHeight: true
          Layout.leftMargin: 10 * uiScale
          Layout.rightMargin: 10 * uiScale
          border.width: 2 * uiScale
          border.color: Colors.primary_container
          radius: 8 * uiScale
          color: "#50000000"

          RowLayout {
            id: headerRow
            anchors {
              top: parent.top
              left: parent.left
              right: parent.right
              margins: 12 * uiScale
            }

            Text {
              Layout.fillWidth: true
              text: "Notifications"
              color: Colors.primary
              font.pixelSize: 28 * uiScale
            }

            Text {
              text: "Clear All"
              color: notServer.history.count > 0 ? Colors.error : Colors.neutral40
              font.pixelSize: 28 * uiScale
              MouseArea {
                anchors.fill: parent
                onClicked: { notServer.clearHistory() }
              }
            }
          }

          ListView {
            id: historyListView
            anchors {
              top: headerRow.bottom
              bottom: parent.bottom
              left: parent.left
              right: parent.right
              leftMargin: 24 * uiScale
              topMargin: 12 * uiScale
              bottomMargin: 12 * uiScale
            }
            clip: true
            spacing: 12 * uiScale

            model: notServer.history

            delegate: PopUp {
              id: historyCard
              width: historyListView.width - 24 * uiScale
              scaleFactor: centerWindow.uiScale
              history: notServer.history
              resolveNotif: (id) => notServer.liveNotification(id)

              ListView.onRemove: SequentialAnimation {
                PropertyAction { target: historyCard; property: "ListView.delayRemove"; value: true }
                ParallelAnimation {
                  NumberAnimation { target: historyCard; property: "opacity"; to: 0; duration: 200 }
                  NumberAnimation { target: historyCard; property: "x"; to: -100; duration: 200 }
                }
                PropertyAction { target: historyCard; property: "ListView.delayRemove"; value: false }
              }
            }

            add: Transition {
              NumberAnimation { properties: "x,y"; from: 100; duration: 120 }
            }

            addDisplaced: Transition {
              NumberAnimation { properties: "x,y"; duration: 120 }
            }

            removeDisplaced: Transition {
              NumberAnimation { properties: "x,y"; duration: 120 }
            }
          }
        }
        RowLayout {
          Monitors {}
          SleepButton {}
          PowerButton {}
        }
      }
    }
}
