import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts
import QtQml.Models
import qs

Rectangle {
  id: root
  readonly property real uiScale: UiScale.factor(screen.width)

  required property var networkStatus

  Layout.fillWidth: true
  Layout.leftMargin: 10 * uiScale
  Layout.rightMargin: 10 * uiScale

  color: mouseArea.containsMouse ? "#30ffffff" : "#50000000"
  Behavior on color { ColorAnimation { duration: 250 } }
  implicitHeight: 96 * uiScale
  radius: 12 * uiScale
  border.width: 2 * uiScale
  border.color: Colors.primary_container

  RowLayout {
    anchors {
      left: parent.left
      leftMargin: 32 * uiScale
      verticalCenter: parent.verticalCenter
    }
    spacing: 24 * uiScale

    Text {
      text: root.networkStatus.currentIcon
      color: root.networkStatus.connected ? Colors.primary : Colors.outline
      font.family: "JetBrainsMono Nerd Font"   // use whatever Nerd Font you have installed
      font.pixelSize: 52 * uiScale
    }

    Text {
      text: root.networkStatus.currentLabel
      color: Colors.primary
      font.pixelSize: 28 * uiScale
    }
  }

  MouseArea {
    id: mouseArea
    objectName: "cardMouseArea"
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: Quickshell.execDetached([
      "hyprctl", "dispatch",
      'hl.dsp.workspace.toggle_special("nmtui")'
    ])
  }
}
