import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import QtQuick.Controls
import qs

Button { // Power button
  id: root
  required property string _text
  required property string command
  Layout.fillWidth: true
  Layout.fillHeight: true
  Layout.leftMargin: GlobalSize.rightBarButtonXMargins
  Layout.rightMargin: GlobalSize.rightBarButtonXMargins
  hoverEnabled: true
  background: Rectangle {
    anchors.fill: parent
    color: parent.hovered ? Colors.primary_fixed : Colors.primary
    border.width: GlobalSize.rightBarButtonBorderWidth
    border.color: Colors.outline
    radius: GlobalSize.rightBarButtonRadius
  }
  Text {
    anchors.centerIn: parent
    color: "black"
    text: root._text 
    font.pixelSize: GlobalSize.rightBarFontSize 
  }
  onClicked: Quickshell.execDetached(["sh", "-c", root.command])
}
