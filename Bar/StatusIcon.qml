import QtQuick

// Compact, rounded status symbols drawn on a 20 × 20 grid.
Canvas {
  id: root
  required property string kind // ethernet or bluetooth
  required property color iconColor
  property bool active: true
  property real uiScale: 1
  width: 20 * uiScale
  height: width

  onKindChanged: requestPaint()
  onIconColorChanged: requestPaint()
  onActiveChanged: requestPaint()
  onWidthChanged: requestPaint()

  onPaint: {
    const ctx = getContext("2d")
    ctx.reset()
    ctx.scale(width / 20, height / 20)
    ctx.strokeStyle = iconColor
    ctx.fillStyle = iconColor
    ctx.lineWidth = 2.2
    ctx.lineCap = "round"
    ctx.lineJoin = "round"
    if (kind === "ethernet") {
      ctx.beginPath()
      ctx.moveTo(4, 4); ctx.lineTo(16, 4); ctx.lineTo(16, 12)
      ctx.lineTo(13, 12); ctx.lineTo(13, 16); ctx.lineTo(7, 16)
      ctx.lineTo(7, 12); ctx.lineTo(4, 12); ctx.closePath(); ctx.stroke()
      ctx.beginPath(); ctx.moveTo(8, 5); ctx.lineTo(8, 8)
      ctx.moveTo(12, 5); ctx.lineTo(12, 8); ctx.stroke()
    } else {
      ctx.beginPath()
      ctx.moveTo(10, 2); ctx.lineTo(10, 18); ctx.lineTo(15, 14)
      ctx.lineTo(5, 6); ctx.moveTo(5, 14); ctx.lineTo(15, 6)
      ctx.lineTo(10, 2); ctx.stroke()
    }
    if (!active) {
      // A contrasting underlay keeps the slash legible across the symbol.
      ctx.strokeStyle = Qt.rgba(0, 0, 0, 0.75)
      ctx.lineWidth = 4.5
      ctx.beginPath(); ctx.moveTo(3, 17); ctx.lineTo(17, 3); ctx.stroke()
      ctx.strokeStyle = iconColor
      ctx.lineWidth = 2
      ctx.beginPath(); ctx.moveTo(3, 17); ctx.lineTo(17, 3); ctx.stroke()
    }
  }
}
