//Credit: Outfoxxxed's Quickshell Example

import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import Quickshell.Io

import qs
import qs.Services as Services

BarBlock {
    id:root
    property string icon: Services.Audio.getIcon(root.node)
    property PwNode node: Pipewire.defaultAudioSink
        //property int padding: 20

        Behavior on implicitWidth {
        NumberAnimation {
            duration: 200
            easing.type: Easing.InOutQuad
        }
    }

    PwObjectTracker {
        objects: [root.node]
    }
    content:BarText {
        icon {
            //color: Dat.Colors.on_background
            text: root.icon
        }

        text {
            //color: Dat.Colors.on_background
            text: (node.audio.volume * 100).toFixed(0) + "%"
        }
    }

    /*MouseArea {
    acceptedButtons: Qt.MiddleButton
    anchors.fill: parent
    onClicked: mevent => Services.Audio.toggleMute(root.node)
    onWheel: mevent => Services.Audio.wheelAction(mevent, root.node)
}*/

Process {
    id:pavucontrol
    running:false
    command: ["pavucontrol"]
}

MouseArea {
    acceptedButtons: Qt.MiddleButton | Qt.RightButton
    anchors.fill:parent
    onClicked:mevent => {
    switch(mevent.button){
    case Qt.MiddleButton:
    Services.Audio.toggleMute(root.node);
    break;
    case Qt.RightButton:
    pavucontrol.running=true;
    break;
}
}
onWheel: mevent => Services.Audio.wheelAction(mevent, root.node)
}
}
