import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Window 2.15
import QtQuick.Controls.Material 2.15
import Calculator 1.0

ApplicationWindow {
    visible: true
    width: 920
    height: 640
    minimumWidth: 920
    minimumHeight: 640
    title: "Калькулятор"
    Material.theme: Material.Dark
    Material.accent: Material.Blue

    property bool clearedOnce: false
    property string currentInput: "0"
    property var historyModel: []

    Calculator {
        id: calculator

        onHistoryChanged: {
            console.log("History changed signal received")
            // Принудительно обновляем модель
            var newHistory = calculator.historyList
            console.log("New history length:", newHistory.length)
            historyModel = newHistory
            historyView.model = historyModel
        }
    }

    Component.onCompleted: {
        console.log("Application loaded")
        historyModel = calculator.historyList
        historyView.model = historyModel
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0
        anchors.margins: 12

        ColumnLayout {
            Layout.preferredWidth: 620
            Layout.fillHeight: true
            spacing: 12

            TextField {
                id: input
                Layout.fillWidth: true
                Layout.preferredHeight: 80
                text: currentInput
                font.pixelSize: 36
                horizontalAlignment: Text.AlignRight
                validator: DoubleValidator {}
                selectByMouse: true
                color: "white"

                background: Rectangle {
                    color: "#2b2b2b"
                    radius: 12
                    border.color: "#3c3c3c"
                }

                Keys.onPressed: {
                    if ((event.modifiers & Qt.ControlModifier) && event.key === Qt.Key_V) {
                        event.accepted = true
                        var clipboardText = ""
                        if (Qt.application && Qt.application.clipboard) {
                            clipboardText = Qt.application.clipboard.text
                        }
                        if (clipboardText) {
                            var cleanedText = clipboardText.replace(',', '.')
                            var number = parseFloat(cleanedText)
                            if (!isNaN(number)) {
                                input.text = number.toString()
                                currentInput = number.toString()
                                clearedOnce = false
                            }
                        }
                    }
                    else if ((event.modifiers & Qt.ControlModifier) && event.key === Qt.Key_Z) {
                        event.accepted = true
                        input.text = calculator.undo()
                        currentInput = input.text
                        clearedOnce = false
                    }
                    else if (event.key === Qt.Key_Escape) {
                        event.accepted = true
                        if (!clearedOnce) {
                            input.text = "0"
                            currentInput = "0"
                            clearedOnce = true
                        } else {
                            input.text = calculator.reset()
                            currentInput = "0"
                            clearedOnce = false
                        }
                    }
                    else if (event.key === Qt.Key_Enter || event.key === Qt.Key_Return) {
                        event.accepted = true
                        finishCalculation()
                    }
                }

                onTextChanged: {
                    currentInput = text
                }
            }

            GridLayout {
                id: buttonsGrid
                columns: 4
                rowSpacing: 12
                columnSpacing: 12
                Layout.fillWidth: true
                Layout.fillHeight: true

                Button {
                    id: b7; text: "7"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b7.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b7.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("7")
                }
                Button {
                    id: b8; text: "8"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b8.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b8.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("8")
                }
                Button {
                    id: b9; text: "9"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b9.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b9.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("9")
                }
                Button {
                    id: bPlus; text: "+"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bPlus.pressed ? "#2b6fb3" : "#246bb0" }
                    contentItem: Text { text: bPlus.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: performOperation("+")
                }

                Button {
                    id: b4; text: "4"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b4.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b4.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("4")
                }
                Button {
                    id: b5; text: "5"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b5.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b5.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("5")
                }
                Button {
                    id: b6; text: "6"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b6.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b6.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("6")
                }
                Button {
                    id: bMinus; text: "-"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bMinus.pressed ? "#2b6fb3" : "#246bb0" }
                    contentItem: Text { text: bMinus.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: performOperation("-")
                }

                Button {
                    id: b1; text: "1"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b1.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b1.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("1")
                }
                Button {
                    id: b2; text: "2"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b2.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b2.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("2")
                }
                Button {
                    id: b3; text: "3"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b3.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b3.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("3")
                }
                Button {
                    id: bMul; text: "*"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bMul.pressed ? "#2b6fb3" : "#246bb0" }
                    contentItem: Text { text: bMul.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: performOperation("*")
                }

                Button {
                    id: b0; text: "0"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: b0.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: b0.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendNumber("0")
                }
                Button {
                    id: bDot; text: "."
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bDot.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: bDot.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: appendDecimal()
                }
                Button {
                    id: bEq; text: "="
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bEq.pressed ? "#1b8b4a" : "#15863f" }
                    contentItem: Text { text: bEq.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: finishCalculation()
                }
                Button {
                    id: bDiv; text: "/"
                    font.pixelSize: 24
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bDiv.pressed ? "#2b6fb3" : "#246bb0" }
                    contentItem: Text { text: bDiv.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 24 }
                    onClicked: performOperation("/")
                }

                Button {
                    id: bf1; text: "x!"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bf1.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: bf1.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: performOperation("x!")
                }
                Button {
                    id: bf2; text: "|x|"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bf2.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: bf2.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: performOperation("|x|")
                }
                Button {
                    id: bf3; text: "x^y"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bf3.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: bf3.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: performOperation("x^y")
                }
                Button {
                    id: bf4; text: "y√x"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bf4.pressed ? "#505050" : "#3a3a3a" }
                    contentItem: Text { text: bf4.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: performOperation("y√x")
                }

                Button {
                    id: bc; text: "C"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bc.pressed ? "#6a6a6a" : "#555555" }
                    contentItem: Text { text: bc.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: { input.text = "0"; currentInput = "0"; }
                }
                Button {
                    id: bac; text: "AC"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bac.pressed ? "#6a6a6a" : "#555555" }
                    contentItem: Text { text: bac.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: { input.text = calculator.reset(); currentInput = "0"; clearedOnce = false; }
                }
                Button {
                    id: bBack; text: "←"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bBack.pressed ? "#6a6a6a" : "#555555" }
                    contentItem: Text { text: bBack.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: backspace()
                }
                Button {
                    id: bUndo; text: "Undo"
                    font.pixelSize: 20
                    Layout.preferredWidth: 110; Layout.preferredHeight: 70
                    background: Rectangle { radius: 14; color: bUndo.pressed ? "#6a6a6a" : "#555555" }
                    contentItem: Text { text: bUndo.text; anchors.centerIn: parent; color: "white"; font.pixelSize: 20 }
                    onClicked: { input.text = calculator.undo(); currentInput = input.text; }
                }
            }
        }

        Rectangle {
            Layout.preferredWidth: 280
            Layout.fillHeight: true
            color: "#1e1e1e"
            radius: 8

            Column {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 8

                Text {
                    text: "История операций (" + historyView.count + ")"
                    color: "white"
                    font.bold: true
                    font.pixelSize: 18
                }

                ListView {
                    id: historyView
                    width: parent.width
                    height: parent.height - 40
                    clip: true
                    spacing: 4

                    delegate: Rectangle {
                        width: historyView.width
                        height: 40
                        color: index % 2 === 0 ? "#2a2a2a" : "#252525"
                        radius: 6

                        Text {
                            text: modelData
                            color: "white"
                            font.pixelSize: 14
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 10
                            anchors.right: parent.right
                            anchors.rightMargin: 10
                            elide: Text.ElideRight
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                console.log("Clicked history item:", index)
                                input.text = calculator.rollback(index + 1)
                                currentInput = input.text
                            }
                        }
                    }

                    ScrollBar.vertical: ScrollBar {
                        policy: ScrollBar.AsNeeded
                        width: 8
                        contentItem: Rectangle {
                            implicitWidth: 8
                            radius: 4
                            color: "#5a5a5a"
                        }
                    }

                    Label {
                        anchors.centerIn: parent
                        text: "История пуста"
                        color: "#666"
                        visible: historyView.count === 0
                    }
                }
            }
        }
    }

    function appendNumber(number) {
        if (currentInput === "0" || clearedOnce) {
            currentInput = number
        } else {
            currentInput += number
        }
        input.text = currentInput
        clearedOnce = false
    }

    function appendDecimal() {
        if (currentInput.indexOf(".") === -1) {
            if (currentInput === "0" || clearedOnce) {
                currentInput = "0."
            } else {
                currentInput += "."
            }
            input.text = currentInput
            clearedOnce = false
        }
    }

    function backspace() {
        if (currentInput.length > 1) {
            currentInput = currentInput.slice(0, -1)
        } else {
            currentInput = "0"
        }
        input.text = currentInput
        clearedOnce = false
    }

    function performOperation(op) {
        var value = parseFloat(currentInput)
        if (isNaN(value)) value = 0

        console.log("Performing operation:", op, "with value:", value)
        var result = calculator.calculate(op, value)
        input.text = result
        currentInput = result
        clearedOnce = false
    }

    function finishCalculation() {
        if (currentInput !== "0") {
            var value = parseFloat(currentInput)
            if (!isNaN(value)) {
                console.log("Finishing calculation with value:", value)
                var result = calculator.calculate("", value)
                input.text = result
                currentInput = result
                clearedOnce = false
            }
        }
    }
}
