// CREDIT: CTT's Quickshell Repo

import QtQuick
import QtQuick.Layouts

Rectangle {
    id:barBlock
    property int padding: 15
        Layout.fillHeight: true
        color: "#121318"
        implicitWidth: contentContainers.width + padding
        //implicitHeight: 30
        radius:5

        property Item content

        Item {
            id:contentContainers
            anchors.centerIn:parent
            implicitWidth: content.implicitWidth
            implicitHeight: content.implicitHeight
            children: content
        }
    }