import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

import qs

BarBlock {
    id:root

    Process {
        id: launcher
        running: false
        command: ["rofi", "-show", "drun"]
    }

    content: BarText {
        text {
            text: "CachyLinux"
        }
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: mevent=>{
        //switch(mevent.button){
        //case(Qt.LeftButton):
        //launcher.running=true;
        //case (Qt.RightButton):
        //GlobalVar.controlPanelsVisible = true ;
        //break;
        if (mevent.button === Qt.LeftButton) {
            launcher.running=true
        }else if (mevent.button === Qt.RightButton){
        GlobalVar.controlPanelsVisible = !GlobalVar.controlPanelsVisible
        }
        }
        }
}   


