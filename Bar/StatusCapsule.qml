import Quickshell.Bluetooth
import QtQuick
import qs

Rectangle {
  id: root
  required property real uiScale
  required property var networkStatus
  required property var notServer
  readonly property var adapter: Bluetooth.defaultAdapter
  readonly property bool bluetoothEnabled: adapter ? adapter.enabled : false
  readonly property bool bluetoothConnected: bluetoothEnabled && Bluetooth.devices.values.some(device => device.connected)

  height: 36 * uiScale
  width: contents.implicitWidth + 24 * uiScale
  radius: 8 * uiScale
  color: Qt.alpha(Colors.background_dark, 0.69)
  border.color: Colors.primary
  border.width: 2 * uiScale

  Row {
    id: contents
    anchors.centerIn: parent
    spacing: 10 * root.uiScale

    Rectangle {
      width: 18 * root.uiScale
      height: width
      radius: width / 2
      color: root.notServer.history.count > 0 ? Colors.primary : Qt.darker(Colors.primary, 2.0)
      anchors.verticalCenter: parent.verticalCenter
    }

    StatusIcon {
      uiScale: root.uiScale
      kind: "ethernet"
      visible: root.networkStatus.wired
      iconColor: Colors.primary
      anchors.verticalCenter: parent.verticalCenter
    }

    Text {
      visible: !root.networkStatus.wired
      text: root.networkStatus.wifiIcon
      color: root.networkStatus.connected ? Colors.primary : Colors.outline
      font.family: "JetBrainsMono Nerd Font"
      font.pixelSize: 25 * root.uiScale
      anchors.verticalCenter: parent.verticalCenter
    }

    StatusIcon {
      uiScale: root.uiScale
      kind: "bluetooth"
      active: root.bluetoothEnabled
      iconColor: root.bluetoothConnected ? Colors.primary : Qt.darker(Colors.primary, 2.0)
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  MouseArea {
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    onClicked: CenterIpcHandler.open = !CenterIpcHandler.open
  }
}
