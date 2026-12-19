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

  implicitHeight: GlobalSize.mediaScanHeight  
  implicitWidth: GlobalSize.mediaWidth
  color: "transparent"
  visible: true
   
  function open() {
    root.implicitHeight = GlobalSize.mediaHeight
  }

  function close () {
    root.implicitHeight = GlobalSize.mediaScanHeight
  }

  Behavior on implicitHeight {
    SpringAnimation { 
      spring: 30
      damping: 1
      epsilon: 0.5
    }
  }


  Shape {
    id: shape
    anchors.fill: parent 
    
    HoverHandler {
      onHoveredChanged: {
        hovered ? root.open() : root.close()
      }
    }
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      fillColor: Qt.alpha(Colors.background_dark, GlobalSize.popupBackOpacity)
      strokeColor: "transparent"

      startX: 0
      startY: root.height

      PathCubic { 
        x: GlobalSize.mediaConcaveRadius; y: GlobalSize.mediaScanHeight; 
        control1X: GlobalSize.mediaConcaveRadius/2; control1Y: root.height
        control2X: GlobalSize.mediaConcaveRadius/2; control2Y: GlobalSize.mediaScanHeight
      } 
      PathLine { x: root.width - GlobalSize.mediaConcaveRadius; y: GlobalSize.mediaScanHeight }
      PathCubic { 
        x: root.width; y: root.height; 
        control1X: root.width - GlobalSize.mediaConcaveRadius/2; control1Y: GlobalSize.mediaScanHeight
        control2X: root.width - GlobalSize.mediaConcaveRadius/2; control2Y: root.height
      } 
      PathLine { x: 0; y: root.height }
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

        Button {
          text: "󰒮"
          palette.buttonText: Colors.primary
          font.pixelSize: GlobalSize.mediaSkipFontSize 
          background: Rectangle {
            color: "transparent"
          }
          onPressed: {
            root.curPlayer.previous()
          }
        }
        
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: GlobalSize.mediaIconSize
          color: "transparent"

          ClippingRectangle {
            anchors {
              top: parent.top
              bottom: parent.bottom
              horizontalCenter: parent.horizontalCenter
            }
            implicitHeight: GlobalSize.mediaIconSize
            implicitWidth: GlobalSize.mediaIconSize
            radius: width/2
            color: "transparent"
            border.width: GlobalSize.mediaIconBorderWidth
            border.color: Colors.primary

            Image {
              anchors.fill: parent
              source: root.curPlayer.trackArtUrl
              fillMode: Image.PreserveAspectCrop

              TapHandler {
                onTapped: root.curPlayer.togglePlaying()
              }

              HoverHandler {
                id: iconHover
              }

              Text {
                anchors.fill: parent
                text: root.curPlayer.isPlaying ? "" : ""
                color: Colors.primary
                font.pixelSize: GlobalSize.mediaPauseFontSize
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                visible: iconHover.hovered
              }
            }
          }
        }

        Button {
          text: "󰒭"
          palette.buttonText: Colors.primary
          font.pixelSize: GlobalSize.mediaSkipFontSize 
          background: Rectangle {
            color: "transparent"
          }
          onPressed: {
            root.curPlayer.next()
          }
        }
      }

      Text { // The title of the media
        Layout.fillWidth: true
        text: root.curPlayer.trackTitle
        horizontalAlignment: Text.AlignHCenter
        font.pixelSize: GlobalSize.mediaTitleFontSize
        font.bold: true
        color: Colors.primary
        wrapMode: Text.Wrap
        maximumLineCount: GlobalSize.mediaTitleLineCount
      }

      Slider {
        id: progressBar
        Layout.alignment: Qt.AlignHCenter
        orientation: Qt.Horizontal
        from: 0
        value: root.curPlayer.position
        to: root.curPlayer.length
        implicitWidth: GlobalSize.mediaSliderWidth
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

      Item { // just to raise shit up
        Layout.fillHeight: true
      }
    } 

  }
}
