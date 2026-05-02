//Credit: Outfoxxxed's Quickshell Example

import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.Services as Services
import qs

BarBlock {
    content: BarText {
        text {
            text: Qt.formatDateTime(Services.Time?.date, "hh:mm ddd,dd/MM/yy")
        }
    }
}

