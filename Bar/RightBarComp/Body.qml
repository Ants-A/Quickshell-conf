import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Wayland
import QtQuick.Controls
import qs


Rectangle {
  anchors {
    right: parent.right
    bottom: parent.bottom
    rightMargin: GlobalSize.barRightBodyRightMargin
    bottomMargin: root.baseHeight + GlobalSize.barRightBodyBottomMargin
  }
  property real heightMult: (rightShape.height - root.baseHeight - anchors.bottomMargin) / (GlobalSize.barRightFullHeight - root.baseHeight)
  width: GlobalSize.barRightBodyWidth
  height: GlobalSize.barRightBodyHeight * heightMult 
  radius: GlobalSize.barRightBodyRadius
  color: Qt.alpha(Colors.background_dark, GlobalSize.barRightBodyBackgroundOpacity)
  border.color: Colors.primary_container
  border.width: GlobalSize.barRightBodyBorderWidth

  ColumnLayout {
    anchors.fill: parent
  }
}
