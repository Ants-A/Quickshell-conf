import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Notifications
import qs

Rectangle {
  id: root

  required property Notification modelData
  property bool multiAction: modelData.actions.length > 1 

  implicitWidth: GlobalSize.notWidth
  implicitHeight: contentRow.height
  color: Qt.alpha(Colors.background_dark, GlobalSize.notOpacity)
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
          return root.modelData.image
        }
        else if (root.modelData.appIcon != "") {
          return root.modelData.appIcon 
        }
        else {
          return ""
        }
      }
      visible: source !== ""
    }

    ColumnLayout {
      Layout.fillWidth: true
      Layout.fillHeight: true

      Text { //Title
        Layout.topMargin:  GlobalSize.notBodyYMargin
        Layout.preferredWidth: GlobalSize.notWidth - 2 * GlobalSize.notBodyXMargin
        text: root.modelData.summary 
        color: "white"
        style: Text.Outline
        styleColor: Colors.primary
        font.pixelSize: GlobalSize.notTitleSize
        wrapMode: Text.Wrap
      }

      Text { //Body
        Layout.bottomMargin: GlobalSize.notBodyYMargin
        Layout.preferredWidth: GlobalSize.notWidth - 2 * GlobalSize.notBodyXMargin
        text: root.modelData.body
        color: "white"
        font.pixelSize: GlobalSize.notBodySize
        wrapMode: Text.Wrap
      }

    }
  }

  MouseArea {
    anchors.fill: parent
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
      root.modelData.expire()
    }
  }
}
