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
  readonly property real batteryFontSize: 20 * scale
  readonly property real sysFontSize: 18 * scale
  readonly property real lockFontSize: 24 * scale
  readonly property real mediaSkipFontSize: 24 * scale
  readonly property real mediaPauseFontSize: 56 * scale
  readonly property real mediaTitleFontSize: 16 * scale
  readonly property real mediaBodyFontSize: 12 * scale

  // Bar variables
  readonly property real barHeight: 28 * scale
  readonly property real barYMargin: 2 * scale
  readonly property real barBackOpacity: 0.5 
  readonly property real barFillOpacity: 0.5
  readonly property real popupBackOpacity:barBackOpacity * (1 + barFillOpacity)
  readonly property real barContentMarginScreen: 12 * scale
  readonly property real barEdgeRadius: 12 * scale
  readonly property real barConcaveRadius: 80 * scale
  readonly property real barFullConcaveRadius: 120 * scale
  readonly property real barConcaveSoftness: 90 * scale

  // Right bar specific
  readonly property real barRightWidth: 450 * scale
  readonly property real barRightFullHeight: 900 * scale
  readonly property real barRightBodyRightMargin: 10 * scale
  readonly property real barRightBodyBottomMargin: 20 * scale
  readonly property real barRightBodyHeight: barRightFullHeight - 40 * scale
  readonly property real barRightBodyWidth: barRightWidth - barFullConcaveRadius
  readonly property real barRightBodyRadius: 16 * scale
  readonly property real barRightBodyBackgroundOpacity: barFillOpacity
  readonly property real barRightBodyBorderWidth: 1 * scale

  // Right menu
  readonly property real rightMenuContentMargin: 8 * scale

  // Left bar specific
  readonly property real barLeftWidth: 450 * scale

  //Battery icon
  readonly property real batteryHeight: 20 * scale
  readonly property real batteryWidth: 50 * scale
  readonly property real batteryRadius: 10 * scale
  readonly property real batteryBackOpacity: 0.2

  //Sys stats
  readonly property real sysXMargin: 8 * scale
  readonly property real sysPillRadius: 10 * scale
  
  //Audio visualizer
  readonly property real visBarCount: 196
  readonly property real visBarOvershoot: 12 * scale
  readonly property real visMinHeight: 2 * scale
  readonly property real visRadius: 1 * scale
  readonly property real visSpacing: 1 * scale
  readonly property real visOpacity: 1

  //Media controls 
  readonly property real mediaWidth: 500 * scale
  readonly property real mediaHeight: 225 * scale
  readonly property real mediaScanHeight: 2 * scale
  readonly property real mediaConcaveRadius: 100 * scale
  readonly property real mediaConcaveSoftness: 40 * scale
  readonly property real mediaContentXMargin: 12 * scale
  readonly property real mediaContentTopMargin: 24 * scale
  readonly property real mediaIconSize: 96 * scale
  readonly property real mediaIconBorderWidth: 2 * scale
  readonly property real mediaSpacing: 8 * scale
  readonly property real mediaSkipSize: 24 * scale
  readonly property real mediaSliderHeight: 8 * scale 
  readonly property real mediaSliderWidth:  mediaWidth - (mediaConcaveRadius + mediaContentXMargin)*2
  readonly property real mediaTitleLineCount: 2
  readonly property real mediaBodyLineCount: 1
  readonly property real mediaSeparatorHeight: 1 * scale

  //Notifications
  readonly property real notWidth: 350 * scale
  readonly property real notHeight: 100 * scale
  readonly property real notRightMargin: 17 * scale
  readonly property real notBottomMargin: 44 * scale
  readonly property real notRadius: 12 * scale
  readonly property real notOpacity: 0.75
  readonly property real notSpacing: 12 * scale
  readonly property real notIconSize: 48 * scale
  readonly property real notTitleSize: 18 * scale
  readonly property real notBodySize: 14 * scale
  readonly property real notBodyYMargin: 8 * scale
  readonly property real notBodyXMargin: 16 * scale
  readonly property real notButtonRound: 4 * scale
  readonly property real notButtonWidth: 64 * scale
  readonly property real notButtonHeight: 28 * scale
  readonly property real notButtonBorderWidth: 2 * scale
  readonly property real notBorderWidth: 1 * scale
  readonly property real notTitleMaxLines: 2
  readonly property real notBodyMaxLines: 4

  //Lock screen
  readonly property real lockWidth: 400 * scale
  readonly property real lockHeight: 60 * scale 
  readonly property real lockRadius: 16 * scale
  readonly property real lockBottomMargin: 36 * scale 
  readonly property real lockBlurRadius: 24  
  readonly property real lockBlurSamples: 24 
  readonly property real lockPadding: 36 * scale 

  // Right bar
  readonly property real rightBarScanWidth: 2 * scale
  readonly property real rightBarScanHeight: 800 * scale
  readonly property real rightBarWidth: 160 * scale
  readonly property real rightBarHeight: 800 * scale
  readonly property real rightBarConcaveRadius: 100 * scale
  readonly property real rightBarConcaveSoftness: 15 * scale
  readonly property real rightBarButtonXMargins: 20 * scale 
  readonly property real rightBarButtonBorderWidth: 3 * scale
  readonly property real rightBarButtonRadius: 10 * scale
  readonly property real rightBarFontSize: 42 * scale
  readonly property real rightBarButtonSpacing: 24 * scale
  readonly property real rightBarIconSize: 80 * scale
  
  // Left bar
  readonly property real leftBarScanWidth: 2 * scale
  readonly property real leftBarScanHeight: 600 * scale
  readonly property real leftBarWidth: 60 * scale
  readonly property real leftBarHeight: 600 * scale
  readonly property real leftBarConcaveRadius: 50 * scale
  readonly property real leftBarFontSize: 24 * scale
  readonly property real leftSliderHandleRadius: 4 * scale
  readonly property real leftSliderHandleSize: 12 * scale
  readonly property real leftSliderWidth: 10 * scale
  readonly property real leftSliderHeight: 150 * scale
}
