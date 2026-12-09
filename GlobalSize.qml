pragma Singleton
import QtQuick
import Quickshell

QtObject {
  readonly property real referenceWidth: 2560
  readonly property real screenWidth: {
    const screens = Quickshell.screens.values
    return screens.length > 0 && screens[0].width > 0
      ? screens[0].width
      : referenceWidth
  }
  readonly property real scale: screenWidth / referenceWidth

  //Font sizes
  readonly property real clockFont: 22 * scale
  readonly property real batteryFontSize: 20
  readonly property real sysFontSize: 18

  // Bar variables
  readonly property real barHeight: 28 * scale
  readonly property real barYMargin: 2 * scale
  readonly property real barRightWidth: 450 * scale
  readonly property real barLeftWidth: 450 * scale
  readonly property real barBackOpacity: 0.69
  readonly property real barContentMarginScreen: 12
  readonly property real barEdgeRadius: 12
  readonly property real barConcaveRadius: 69

  //Battery icon
  readonly property real batteryHeight: 20
  readonly property real batteryWidth: 50
  readonly property real batteryRadius: 10
  readonly property real batteryBackOpacity: 0.2

  //Sys stats
  readonly property real sysXMargin: 8
  readonly property real sysPillRadius: 10
}
