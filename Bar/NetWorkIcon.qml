import Quickshell
import Quickshell.Networking
import QtQuick
import qs

Text {
  text: {
    if (NetWorkInfo.curDevice.type == DeviceType.Wired){
      return "󰈀"
    }
    if (!Networking.wifiEnabled || NetWorkInfo.curNetwork == null || NetWorkInfo.curNetwork.state == ConnectionState.Disconnected){
      return "󰤭"
    }
    if (NetWorkInfo.curNetwork.state == ConnectionState.Connecting){      
      return "󰤯"
    }
    if (NetWorkInfo.curNetwork.state == ConnectionState.Connected){
      const s = NetWorkInfo.curNetwork.signalStrength
      if (s > 0.75) {return "󰤨"}
      if (s > 0.5) {return "󰤥"}
      if (s > 0.25) {return "󰤢"}
      if (s > 0.05) {return "󰤟"}
    }
  } 
  color: Colors.primary
  font.pixelSize: GlobalSize.clockFont
}
