import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower

import qs

Rectangle {
  id: mainRect

  visible: UPower.displayDevice.isLaptopBattery
  property var device: UPower.displayDevice
  property real percent: (device?.percentage ?? 0) * 1.25
  property real pct: Math.round(percent * 100)
  property bool charging: device?.state === UPowerDeviceState.Charging
  property string text: (charging ? "󱐋" : "") + pct

  implicitWidth: GlobalSize.batteryWidth
  implicitHeight: GlobalSize.batteryHeight
  radius: GlobalSize.batteryRadius
  color: Qt.alpha(Colors.background_dark, GlobalSize.batteryBackOpacity)
  clip: true

  Rectangle {
    id: progressRect
    anchors {
      left: parent.left
      top: parent.top
      bottom: parent.bottom
    }
    color: Colors.primary
    implicitWidth: GlobalSize.batteryWidth* mainRect.percent
    topLeftRadius: GlobalSize.batteryRadius
    bottomLeftRadius: GlobalSize.batteryRadius
    topRightRadius: GlobalSize.batteryRadius * mainRect.percent
    bottomRightRadius: GlobalSize.batteryRadius * mainRect.percent
  } 

  Text { //Text over area, where no battery charge
    id: percentageTextWhite
    text: mainRect.text
    height: mainRect.height
    width: mainRect.width
    color: "white"
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
    font.pixelSize: GlobalSize.batteryFontSize
  }

  Rectangle {
    id: progressTextRect
    anchors {
      left: parent.left
      top: parent.top
      bottom: parent.bottom
    }
    color: "transparent"
    implicitWidth: GlobalSize.batteryWidth * mainRect.percent
    clip: true

    Text { //Text over area, where no battery charge
      id: percentageTextBlack
      text: mainRect.text 
      height: mainRect.height
      width: mainRect.width
      color: "black"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      font.pixelSize: GlobalSize.batteryFontSize
    }
  } 
}
