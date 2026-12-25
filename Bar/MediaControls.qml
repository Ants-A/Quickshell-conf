import Quickshell
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import Quickshell.Services.Pipewire
import Quickshell.Services.Mpris
import Quickshell.Widgets
import qs

PopupWindow {
  id: root

  property MprisPlayer curPlayer: Mpris.players.values[0]
  FrameAnimation {
    running: curPlayer.playbackState == MprisPlaybackState.Playing
    onTriggered: curPlayer.positionChanged()
  }

  implicitHeight: GlobalSize.mediaHeight  
  implicitWidth: GlobalSize.mediaWidth
  mask: Region { item: shape }
  color: "transparent"
  visible: true
   
  function open() {
    shape.height = GlobalSize.mediaHeight
  }

  function close () {
    shape.height = GlobalSize.mediaScanHeight
  }

  Shape {
    id: shape
    anchors {
      left: parent.left
      right: parent.right
      bottom: parent.bottom
    } 
    height: GlobalSize.mediaScanHeight
    Behavior on height {
      SpringAnimation { 
        spring: 20
        damping: 1
        epsilon: 0.5
      }
    }
    
    HoverHandler {
      onHoveredChanged: {
        hovered ? root.open() : root.close()
      }
    }
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      id: path
      fillColor: Qt.alpha(Colors.background_dark, GlobalSize.popupBackOpacity)
      strokeColor: Qt.alpha(Colors.primary, GlobalSize.popupBackOpacity)

      property real k: Math.max(
        0.5, 
        Math.min(
          1.0, 
          Math.sqrt(2 * (shape.height) * GlobalSize.mediaConcaveSoftness / 3) 
          / GlobalSize.mediaConcaveRadius 
        )
      )

      startX: 0
      startY: shape.height

      PathCubic { 
        x: GlobalSize.mediaConcaveRadius; y: GlobalSize.mediaScanHeight; 
        control1X: GlobalSize.mediaConcaveRadius * path.k; control1Y: shape.height
        control2X: GlobalSize.mediaConcaveRadius * (1 - path.k); control2Y: GlobalSize.mediaScanHeight
      } 
      PathLine { x: shape.width - GlobalSize.mediaConcaveRadius; y: GlobalSize.mediaScanHeight }
      PathCubic { 
        x: shape.width; y: shape.height; 
        control1X: shape.width - GlobalSize.mediaConcaveRadius * (1 - path.k); control1Y: GlobalSize.mediaScanHeight
        control2X: shape.width - GlobalSize.mediaConcaveRadius * path.k; control2Y: shape.height
      } 
      PathLine { x: 0; y: shape.height }
    }

    ColumnLayout {
      anchors{
        fill: parent
        leftMargin: GlobalSize.mediaConcaveRadius + GlobalSize.mediaContentXMargin
        rightMargin: GlobalSize.mediaConcaveRadius + GlobalSize.mediaContentXMargin
        topMargin: GlobalSize.mediaScanHeight + GlobalSize.mediaContentTopMargin
      }
      spacing: GlobalSize.mediaSpacing

      RowLayout { //Icon and previous/next buttons
        Layout.fillWidth: true
        Layout.preferredHeight: GlobalSize.mediaIconSize

        ClippingRectangle { //track Art icon
          Layout.preferredWidth: GlobalSize.mediaIconSize
          Layout.preferredHeight: GlobalSize.mediaIconSize
          radius: width/2
          color: "transparent"
          border.width: GlobalSize.mediaIconBorderWidth
          border.color: Colors.primary

          Image {
            anchors.fill: parent
            source: root.curPlayer.trackArtUrl
            fillMode: Image.PreserveAspectCrop

            HoverHandler {
              id: iconHover
            }
          }
        }

        ColumnLayout { //author, title and album
          Layout.fillWidth: true
          Layout.fillHeight: true

          Text { // The title of the media
            Layout.fillWidth: true
            text: root.curPlayer.trackTitle
            horizontalAlignment: Text.AlignLeft
            font.pixelSize: GlobalSize.mediaTitleFontSize
            font.bold: true
            color: Colors.primary
            wrapMode: Text.WrapAnywhere
            maximumLineCount: GlobalSize.mediaBodyLineCount
          }

          Rectangle { // Separator
            Layout.fillWidth: true
            color: Colors.on_primary
            implicitHeight: GlobalSize.mediaSeparatorHeight
            radius: GlobalSize.mediaSeparatorHeight
          }

          Text { // The author of the media
            Layout.fillWidth: true
            text: root.curPlayer.trackArtist
            horizontalAlignment: Text.AlignLeft
            font.pixelSize: GlobalSize.mediaBodyFontSize
            color: Colors.primary
            wrapMode: Text.Wrap
            maximumLineCount: GlobalSize.mediaBodyLineCount
          }

          Text { // The album of the media
            Layout.fillWidth: true
            text: root.curPlayer.trackAlbum
            horizontalAlignment: Text.AlignLeft
            font.pixelSize: GlobalSize.mediaBodyFontSize
            color: Colors.primary
            wrapMode: Text.Wrap
            maximumLineCount: GlobalSize.mediaBodyLineCount
          }
        }
      }

      RowLayout {
        id: sliderRow
        Layout.fillWidth: true
        spacing: 2

        Button {
          id: backButton
          text: "󰒮"
          implicitWidth: GlobalSize.mediaSkipSize
          palette.buttonText: Colors.primary
          font.pixelSize: GlobalSize.mediaSkipFontSize 
          background: Rectangle {
            color: "transparent"
          }
          onPressed: {
            root.curPlayer.previous()
          }
        }
        Button {
          id: pauseButton
          text: root.curPlayer.isPlaying ? "" : ""
          implicitWidth: GlobalSize.mediaSkipSize
          palette.buttonText: Colors.primary
          font.pixelSize: GlobalSize.mediaSkipFontSize 
          background: Rectangle {
            color: "transparent"
          }
          onPressed: {
            root.curPlayer.togglePlaying()
          }
        }
        Button {
          id: nextButton
          text: "󰒭"
          implicitWidth: GlobalSize.mediaSkipSize
          palette.buttonText: Colors.primary
          font.pixelSize: GlobalSize.mediaSkipFontSize 
          background: Rectangle {
            color: "transparent"
          }
          onPressed: {
            root.curPlayer.next()
          }
        }


        Slider {
          id: progressBar
          orientation: Qt.Horizontal
          from: 0
          value: root.curPlayer.position
          to: root.curPlayer.length
          implicitWidth: GlobalSize.mediaSliderWidth - nextButton.width - backButton.width - pauseButton.width - sliderRow.spacing*3
          implicitHeight: GlobalSize.mediaSliderHeight
          onMoved: {
            root.curPlayer.position = value
          }
          background: Rectangle {
            x: progressBar.leftPadding + (progressBar.availableWidth - width) / 2
            y: progressBar.topPadding
            implicitWidth: progressBar.availableWidth
            implicitHeight: progressBar.height
            radius: width / 2
            color: Colors.on_primary

            Rectangle {
              implicitWidth: progressBar.visualPosition * parent.width
              implicitHeight: parent.height
              radius: width / 2
              color: Colors.primary
            }
          }
          handle: Rectangle {
            implicitWidth: GlobalSize.leftSliderHandleSize
            implicitHeight: GlobalSize.leftSliderHandleSize
            radius: GlobalSize.leftSliderHandleRadius
            color: Colors.primary

            x: progressBar.leftPadding + progressBar.visualPosition * (progressBar.availableWidth - width)
            y: progressBar.topPadding + (progressBar.availableHeight - height) / 2
          }
        }

      }

      Item { // just to raise shit up
        Layout.fillHeight: true
      }
    } 

  }
}
