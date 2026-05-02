//Control Panel. Extremely WIP
import QtQuick
import QtQuick.Layouts
import qs
import Quickshell
import Quickshell.Widgets
import Quickshell.Wayland

Scope {
    Variants {
        model: Quickshell.screens
        PanelWindow {
            id:controlPanel
            required property var modelData
            screen: modelData

            color:'#3a2929'
            implicitHeight: 1000
            implicitWidth:500
            visible: true
            anchors {
                top: true
                right: true
            }
            
            Rectangle{
                color:"black"
            }
        }
    }
}