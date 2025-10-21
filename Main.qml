import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 640
    height: 480
    visible: true
    title: qsTr("Exercise 4 - QML UI")

    background: Rectangle {
        color: "white"
    }

    Column {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 20
        spacing: 10

        Button {
            id: myButton
            width: parent.width - 40
            property bool isClicked: false
            text: isClicked ? "Clicked!" : "Click Me"
            onClicked: {
                isClicked = !isClicked
                console.log("Button clicked!")
            }
        }

        ListView {
            width: parent.width - 40
            height: 300
            clip: true

            model: ListModel {
                ListElement { name: "Item 1" }
                ListElement { name: "Item 2" }
                ListElement { name: "Item 3" }
            }

            delegate: Rectangle {
                width: ListView.view.width
                height: 50
                color: "lightgray"
                border.color: "black"

                Text {
                    anchors.centerIn: parent
                    text: name
                }
            }
        }

        Button {
            width: parent.width - 40
            text: "Open Popup"
            onClicked: popup.open()
        }
    }

    Popup {
        id: popup
        anchors.centerIn: parent
        width: 300
        height: 200
        modal: true
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

        background: Rectangle {
            color: "white"
            border.color: "black"
            border.width: 2
            radius: 5
        }

        Column {
            anchors.centerIn: parent
            spacing: 20

            Text {
                text: "This is a Popup!"
                font.pixelSize: 20
            }

            Button {
                text: "Close"
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: popup.close()
            }
        }
    }
}
