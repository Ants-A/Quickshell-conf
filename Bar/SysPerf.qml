import Quickshell
import QtQuick
import QtQuick.Layouts
// Custom made
import qs

RowLayout{
  id: root
  anchors.fill: parent
  spacing: 6

  property color pillBack: Qt.alpha(Colors.background_dark, GlobalSize.batteryBackOpacity)

  Rectangle {
    Layout.fillHeight: true
    Layout.leftMargin: GlobalSize.barContentMarginScreen 
    Layout.bottomMargin: (GlobalSize.barHeight - sysCPU.contentHeight) / 2
    Layout.topMargin: (GlobalSize.barHeight - sysCPU.contentHeight) / 2

    Layout.preferredWidth: sysCPU.contentWidth + 2 * GlobalSize.sysXMargin
    color: root.pillBack
    radius: GlobalSize.sysPillRadius

    Text { // The system stats, ram, cpu and gpu usage 
      id: sysCPU
      anchors {
        leftMargin: GlobalSize.sysXMargin 
        rightMargin: GlobalSize.sysXMargin
        centerIn: parent
      }
      text: 
        "󰍛 " + Math.round(SysStats.cpuUsage).toString().padStart(2, " ") + "%"
      horizontalAlignment: Text.AlignRight
      verticalAlignment: Text.AlignHCenter
      font.pixelSize: GlobalSize.sysFontSize
      font.bold: true
      color: Colors.primary
    }
  }

  Rectangle {
    Layout.fillHeight: true
    Layout.bottomMargin: (GlobalSize.barHeight - sysGPU.contentHeight) / 2
    Layout.topMargin: (GlobalSize.barHeight - sysGPU.contentHeight) / 2

    Layout.preferredWidth: sysGPU.contentWidth + 2 * GlobalSize.sysXMargin
    color: root.pillBack    
    radius: GlobalSize.sysPillRadius

    Text { // The system stats, ram, cpu and gpu usage 
      id: sysGPU
      anchors {
        leftMargin: GlobalSize.sysXMargin 
        rightMargin: GlobalSize.sysXMargin
        centerIn: parent
      }
      text: 
        "󰢮  " + Math.round(SysStats.gpuUsage).toString().padStart(2, " ") + "%"
      horizontalAlignment: Text.AlignRight
      verticalAlignment: Text.AlignHCenter
      font.pixelSize: GlobalSize.sysFontSize
      font.bold: true
      color: Colors.primary
    }
  }
  
  Rectangle {
    Layout.fillHeight: true
    Layout.bottomMargin: (GlobalSize.barHeight - sysRam.contentHeight) / 2
    Layout.topMargin: (GlobalSize.barHeight - sysRam.contentHeight) / 2

    Layout.preferredWidth: sysRam.contentWidth + 2 * GlobalSize.sysXMargin
    color: root.pillBack    
    radius: GlobalSize.sysPillRadius

    Text { // The system stats, ram, cpu and gpu usage 
      id: sysRam
      anchors {
        leftMargin: GlobalSize.sysXMargin 
        rightMargin: GlobalSize.sysXMargin
        centerIn: parent
      }
      text: 
        "\uefc5  " + SysStats.memUsedGb.toFixed(1) + " GB"
      horizontalAlignment: Text.AlignRight
      verticalAlignment: Text.AlignHCenter
      font.pixelSize: GlobalSize.sysFontSize
      font.bold: true
      font.family: "Symbols Nerd Font"
      color: Colors.primary
    }
  }

  Item {
    Layout.fillWidth: true
  }
}

