//Credit: Outfoxxxed's Quickshell Example

import QtQuick
import QtQuick.Layouts

RowLayout {
  id: root

  property alias icon: icon
    property alias text: text

      anchors.centerIn: parent
      height: parent.height ? parent.height : 1

      Item {
        id: iconContainer
        Layout.fillHeight: true
        implicitWidth: icon.width


        Text {
          id: icon
          color:"#e2e2e2"
          anchors.centerIn: parent
          font.family: "Material Symbols Rounded"
          font.pointSize: 10
        }
      }

      Item {
        id: textContainer

        Layout.fillHeight: true
        implicitWidth: text.width

        Text {
          id: text
          color:"#e2e2e2"
          anchors.centerIn: parent
          font.family: "Maple Mono NF"
          font.pointSize: 10
        }
      }
    }


