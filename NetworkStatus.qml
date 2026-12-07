import Quickshell
import Quickshell.Io
import QtQuick

Scope {
  id: root

  // --- Network state ---
  property string ssid: ""
  property int signal: 0
  property bool wifiConnected: ssid !== ""
  property bool wired: false

  // Anything connected at all (wired or Wi-Fi)
  property bool connected: wired || wifiConnected

  // Material Design glyphs (nf-md-*), built from code points
  // so they can't get mangled by copy/paste.
  readonly property string wifiIcon: {
    if (!wifiConnected) return String.fromCodePoint(0xF092E)   // 󰤮 off
    if (signal >= 80) return String.fromCodePoint(0xF0928)     // 󰤨 full
    if (signal >= 60) return String.fromCodePoint(0xF0925)     // 󰤥
    if (signal >= 40) return String.fromCodePoint(0xF0922)     // 󰤢
    if (signal >= 20) return String.fromCodePoint(0xF091F)     // 󰤟
    return String.fromCodePoint(0xF092F)                       // 󰤯 very weak
  }

  // nf-md-ethernet
  readonly property string wiredIcon: String.fromCodePoint(0xF08B9) // 󰢹

  // Wired takes priority over Wi-Fi when both are up
  readonly property string currentIcon: wired ? wiredIcon : wifiIcon
  readonly property string currentLabel: wired ? "Wired" : (wifiConnected ? ssid : "Not connected")

  // Checks whether an ethernet device is connected
  Process {
    id: wiredProc
    command: ["nmcli", "-t", "-f", "TYPE,STATE", "dev"]
    stdout: StdioCollector {
      onStreamFinished: {
        let found = false
        for (const line of text.split("\n")) {
          // Format: ethernet:connected  (may also be "connected (externally)")
          if (/^ethernet:connected/.test(line)) {
            found = true
            break
          }
        }
        root.wired = found
      }
    }
  }

  // Runs nmcli and parses the active Wi-Fi connection
  Process {
    id: wifiProc
    command: ["nmcli", "-t", "-f", "ACTIVE,SSID,SIGNAL", "dev", "wifi"]
    stdout: StdioCollector {
      onStreamFinished: {
        let found = false
        for (const line of text.split("\n")) {
          // Format: yes:SSID:SIGNAL  (colons inside the SSID are escaped as \:)
          const m = line.match(/^yes:(.*):(\d+)$/)
          if (m) {
            root.ssid = m[1].replace(/\\:/g, ":")
            root.signal = parseInt(m[2])
            found = true
            break
          }
        }
        if (!found) {
          root.ssid = ""
          root.signal = 0
        }
      }
    }
  }

  // Poll every 5 seconds (and once immediately)
  Timer {
    interval: 5000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      if (!wiredProc.running) wiredProc.running = true
      if (!wifiProc.running) wifiProc.running = true
    }
  }

}
