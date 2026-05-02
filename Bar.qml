// Bar.qml
import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Wayland
import qs.Widgets as Wid

Scope {
  id: bar

  Variants {
    model: Quickshell.screens

    delegate: WlrLayershell {
      required property ShellScreen modelData
      screen: modelData

      color:'#1b1b1b'
      implicitHeight: 35

      anchors {
        top: true
        left: true
        right: true
      }

      RowLayout {
        anchors.fill:parent
        anchors.margins:5

        //left block
        RowLayout {
          Layout.alignment:Qt.AlignLeft
          Wid.OsIcon {}
          Wid.AWindow {}
        }

        //right block
        RowLayout {
          Layout.alignment:Qt.AlignRight
          Wid.SystemTray {}
          Wid.Volume {}
          Wid.Clock {}
          BarBlock{
            content:BarText{
              text{text: GlobalVar.controlPanelsVisible}
            }
          }
        }

      }
    }
  }
}