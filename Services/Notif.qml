import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Notifications

Scope {
    Variants {
        model:Quickshell.screens

        PanelWindow {
            required property var modelData
            screen: modelData
            id:root
            color:"transparent"
            implicitWidth:400
            implicitHeight: modelData.width

            anchors {
                top: true
                right: true
            }

            mask:Region {
                item:list.contentItem
            }

            NotificationServer {
                id:notificationServer
                bodyMarkupSupported: true
                inlineReplySupported: true
                keepOnReload: true
                persistenceSupported: true
                actionsSupported: true
                bodySupported: true
                bodyImagesSupported: false
                imageSupported: true
                actionIconsSupported: true
                onNotification: motif=> motif.tracked = true
            }

            ListView {
                id:list
                model: notificationServer.trackedNotifications
                spacing: 10

                anchors.fill: parent
                anchors.margins: 10

                delegate: WrapperRectangle {
                    id: notifDelegate

                    required property Notification modelData

                    implicitWidth: 380
                    radius: 12
                    border.color:modelData.urgency===NotificationUrgency.Critical? "red":"white"
                    border.width:2
                    color:'#1b1b1b'
                    margin:10
                    clip:true

                    //Self destroy timer
                    Timer {
                        interval:notifDelegate.modelData.expireTimeout === -1 ? 5000 : notifDelegate.modelData.expireTimeout
                        running:true
                        onTriggered:notifDelegate.modelData.expire()
                    }

                    ColumnLayout {
                        RowLayout {
                            GridLayout {
                                columns: 2
                                rowSpacing: 5
                                columnSpacing: 6

                                IconImage {
                                    source: Quickshell.iconPath(notifDelegate.modelData.appIcon, true)
                                    implicitSize: 60
                                    Layout.rowSpan: 3
                                }

                                Text {
                                    text: notifDelegate.modelData.appName
                                    elide: Qt.ElideRight
                                    Layout.fillWidth: true
                                    color: 'white'
                                    font.weight: Font.Bold
                                }

                                Text {
                                    text: notifDelegate.modelData.summary
                                    elide: Qt.ElideRight
                                    Layout.fillWidth: true
                                    color: 'white'
                                }

                                Text {
                                    text: notifDelegate.modelData.body
                                    elide: Qt.ElideRight
                                    Layout.fillWidth: true
                                    color: 'white'
                                    wrapMode: Text.WordWrap
                                    maximumLineCount:3
                                }
                            }

                            Rectangle {
                                width:20
                                height:20
                                radius:10
                                Layout.alignment: Qt.AlignTop
                                color:"white"
                                z:15
                                Text {
                                    text:"x"
                                    anchors.centerIn: parent
                                    padding:10
                                }
                                MouseArea {
                                    anchors.fill: parent
                                    acceptedButtons: Qt.LeftButton
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked:notifDelegate.modelData.expire()
                                }

                            }
                        }

                        RowLayout {
                            Layout.alignment:Qt.AlignRight
                            Repeater {
                                model:notifDelegate.modelData?.actions
                                Rectangle {
                                    implicitHeight: 24
                                    implicitWidth:Math.max(actionText.implicitWidth + 12, 50)
                                    radius:10
                                    color: "red"
                                    required property NotificationAction modelData
                                    Text {
                                        id:actionText
                                        text:parent.modelData?.text ?? "View"
                                        anchors.centerIn: parent
                                    }
                                    MouseArea {
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        acceptedButtons: Qt.LeftButton
                                        onClicked: {
                                            parent.modelData.invoke()
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}