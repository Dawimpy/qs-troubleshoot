import QtQuick
import Quickshell.Wayland
import qs

BarBlock {
  id:root
  property string actWinName: activeWindow?.activated ? activeWindow?.appId : ""
    readonly property Toplevel activeWindow: ToplevelManager.activeToplevel
      visible: (actWinName? true:false)
      Behavior on implicitWidth {
      NumberAnimation {
        duration: 100
        easing.type: Easing.InOutQuad
      }
    }
    content: BarText {
      text {
        id: windowNameText
        //anchors.centerIn: parent
        //SScolor: Dat.Colors.on_primary_container
        elide: Text.ElideMiddle
        //pointSize: 11
        horizontalAlignment: Text.AlignHCenter
        text: actWinName
        width: (windowNameText.contentWidth > root.maximumWidth) ? root.maximumWidth : undefined
      }
    }
  }