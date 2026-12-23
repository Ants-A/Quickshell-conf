import Quickshell
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell.Services.Notifications
import qs

Rectangle {
  id: root

  required property Notification modelData
  property bool multiAction: modelData.actions.length > 1 
  property bool imageVisible: false

  implicitWidth: GlobalSize.notWidth
  implicitHeight: contentRow.height
  color: Qt.alpha(Colors.background_dark, GlobalSize.notOpacity)
  border.width: GlobalSize.notBorderWidth
  border.color: Qt.alpha(Colors.primary, GlobalSize.notOpacity)
  radius: GlobalSize.notRadius

  RowLayout {
    id: contentRow
    implicitHeight: GlobalSize.notHeight
    spacing: GlobalSize.notBodyXMargin

    Image {
      Layout.preferredWidth: GlobalSize.notIconSize
      Layout.preferredHeight: GlobalSize.notIconSize
      Layout.leftMargin: GlobalSize.notBodyXMargin
      fillMode: Image.PreserveAspectCrop
      asynchronous: true
      source: {
        if (root.modelData.image != "") {
          root.imageVisible = true
          return root.modelData.image
        }
        else if (root.modelData.appIcon != "") {
          root.imageVisible = true
          return root.modelData.appIcon 
        }
        else {
          return ""
        }
      }
      visible: source != ""
    }

    ColumnLayout {
      Layout.fillWidth: true
      Layout.fillHeight: true

      Text { //Title
        Layout.topMargin:  GlobalSize.notBodyYMargin
        Layout.leftMargin: root.imageVisible ? 0 : GlobalSize.notBodyXMargin
        Layout.preferredWidth: GlobalSize.notWidth - 2 * GlobalSize.notBodyXMargin - GlobalSize.notIconSize
        text: root.modelData.summary 
        color: "white"
        style: Text.Outline
        styleColor: Colors.primary
        font.pixelSize: GlobalSize.notTitleSize
        wrapMode: Text.Wrap
        maximumLineCount: GlobalSize.notTitleMaxLines
      }

      Text { //Body
        Layout.bottomMargin: GlobalSize.notBodyYMargin
        Layout.leftMargin: root.imageVisible ? 0 : GlobalSize.notBodyXMargin
        Layout.preferredWidth: GlobalSize.notWidth - 2 * GlobalSize.notBodyXMargin - GlobalSize.notIconSize
        text: root.modelData.body
        color: "white"
        font.pixelSize: GlobalSize.notBodySize
        wrapMode: Text.Wrap
        maximumLineCount: GlobalSize.notBodyMaxLines
      }

      RowLayout {
        Repeater { 
          model: root.modelData.actions
          delegate: RoundButton {
            id: actionBtn
            required property NotificationAction modelData
            Layout.preferredWidth: GlobalSize.notButtonWidth
            Layout.preferredHeight: GlobalSize.notButtonHeight
            Layout.bottomMargin: GlobalSize.notBodyYMargin

            background: Rectangle {
              anchors.fill: parent
              color: actionBtn.hovered ? Colors.primary : Colors.secondary
              border.width: GlobalSize.notButtonBorderWidth
              border.color: actionBtn.hovered ? Colors.primary_container : Colors.primary
              radius: GlobalSize.notButtonRound
            }

            text: modelData.text 
            onClicked: {
              modelData.invoke()
            }
            visible: root.multiAction
          }
        } 
      }
    }
  }

  MouseArea {
    id: mouseArea
    anchors.fill: parent
    hoverEnabled: true
    z: -1
    onClicked: {
      if (root.modelData.actions.length === 1) {
        root.modelData.actions[0].invoke()
      }
      root.modelData.dismiss()
    }
  }

  Timer {
    running: true
    repeat: false
    interval: 5000
    onTriggered: {
      if (mouseArea.containsMouse){
        mouseOverTimer.running = true;
      }
      else {
        root.modelData.expire()
      }
    }
  }

  Timer { //Makes it, so notification stays when mouse over
    id: mouseOverTimer
    interval: 100
    repeat: true 
    onTriggered: {
      if (!mouseArea.containsMouse){
        root.modelData.expire()
      }
    }
  }
}
