pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking

Singleton {
  property NetworkDevice curDevice: {
    for (const a of Networking.devices.values) {
      if (a.connected) {
        return a
      }
    }
    return null
  }
  property Network curNetwork: {
    for (const a of curDevice.networks.values){
      if (a.connected) {
        return a
      }
    }
    return null
  }
}
