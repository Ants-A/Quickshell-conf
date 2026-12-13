pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import QtQuick.Layouts
import QtQml.Models

Singleton {
  id: root

  readonly property NotificationServer server: notServer

  NotificationServer {
    id: notServer
    bodyImagesSupported: true
    bodyHyperlinksSupported: true
    actionsSupported: true
    actionIconsSupported: true
    keepOnReload: false
    imageSupported: true
    persistenceSupported: true


    onNotification: n => {
      n.tracked = true
      Quickshell.execDetached(["paplay", "/usr/share/sounds/freedesktop/stereo/message.oga"])
    }
  } 
}
