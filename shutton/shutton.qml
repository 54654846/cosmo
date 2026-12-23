import Quickshell
import QtQuick

// Caja contenedora

FloatingWindow {
    color: "transparent"
    implicitWidth: 200
    implicitHeight: 200
    minimumSize: Qt.size(200, 200)
    maximumSize: Qt.size(200, 200)

    Rectangle {
        id: panel
        anchors.fill: parent
        color: "#323640"

        property string accion: ""       // "", "apagar" o "reiniciar"
        property int restantes: 10
        property string verbo: accion === "apagar" ? "Apagando" : "Reiniciando"

        function iniciar(nueva) {
            accion = nueva
            restantes = 10
            cuenta.restart()
        }

        function cancelar() {
            cuenta.stop()
            accion = ""
            restantes = 10
        }

        function pulsar(nueva) {
            if (accion === nueva)
                cancelar()
            else
                iniciar(nueva)
        }

        Timer {
            id: cuenta
            interval: 1000
            repeat: true
            onTriggered: {
                panel.restantes--
                if (panel.restantes <= 0) {
                    cuenta.stop()
                    if (panel.accion === "apagar")
                        Quickshell.execDetached(["systemctl", "poweroff"])
                    else if (panel.accion === "reiniciar")
                        Quickshell.execDetached(["systemctl", "reboot"])
                }
            }
        }

        Text {
            text: panel.accion === ""
                  ? "Escoge una opción"
                  : panel.verbo + " en " + panel.restantes + "..."
            x: 5
            y: 15
            color: "#DAA78F"
            font.pixelSize: 15
            font.family: "Hurmit Nerd Font"
        }

        // Bloquear
        Rectangle {
            width: 190
            height: 40
            color: "#415768"
            anchors.horizontalCenter: parent.horizontalCenter
            y: 40

            Rectangle {
                width: 30
                height: 30
                color: "#415768"
                anchors.verticalCenter: parent.verticalCenter
                x: 20

                Text {
                    text: "↪"
                    anchors.centerIn: parent
                    font.pixelSize: 20
                    color: "white"
                }
            }

            Text {
                text: "Bloquear"
                anchors.verticalCenter: parent.verticalCenter
                x: 70
                color: "#DAA78F"
                font.pixelSize: 15
                font.family: "Hurmit Nerd Font"
            }

            MouseArea {
                id: bloquear
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["hyprlock"])
            }
        }

        // Reiniciar
        Rectangle {
            width: 190
            height: 40
            color: "#415768"
            anchors.horizontalCenter: parent.horizontalCenter
            y: 90

            Rectangle {
                width: 30
                height: 30
                color: "#415768"
                anchors.verticalCenter: parent.verticalCenter
                x: 20

                Text {
                    text: "↻"
                    anchors.centerIn: parent
                    font.pixelSize: 20
                    color: "white"
                }

            }

            Text {
                text: panel.accion === "reiniciar" ? "Cancelar" : "Reiniciar"
                anchors.verticalCenter: parent.verticalCenter
                x: 70
                color: "#DAA78F"
                font.pixelSize: 15
                font.family: "Hurmit Nerd Font"
            }

            MouseArea {
                id: reiniciar
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: panel.pulsar("reiniciar")
            }
        }

        // Apagar
        Rectangle {
            width: 190
            height: 40
            color: "#415768"
            anchors.horizontalCenter: parent.horizontalCenter
            y: 140

            Rectangle {
                width: 30
                height: 30
                color: "#415768"
                anchors.verticalCenter: parent.verticalCenter
                x: 20

                Text {
                    text: "⏻"
                    anchors.centerIn: parent
                    font.pixelSize: 29
                    color: "white"
                }

            }

            Text {
                text: panel.accion === "apagar" ? "Cancelar" : "Apagar"
                anchors.verticalCenter: parent.verticalCenter
                x: 70
                color: "#DAA78F"
                font.pixelSize: 15
                font.family: "Hurmit Nerd Font"
            }

            MouseArea {
                id: apagar
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: panel.pulsar("apagar")
            }
        }
    }
}