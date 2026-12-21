import Quickshell
import QtQuick
import Quickshell.Io

// Caja grande

FloatingWindow {
    color: "transparent"
    implicitWidth: 300
    implicitHeight: 300
    minimumSize: Qt.size(300, 300)
    maximumSize: Qt.size(300, 300)

Rectangle {
    anchors.centerIn: parent
    width: 300
    height: 300
    color: "#EDF7BD"
    radius: 8

    Image {
        anchors.fill: parent
        source: "/home/cosmoss/Documentos/quickshell/music_widget/fruiger.jpeg"
        fillMode: Image.PreserveAspectCrop
        sourceSize: Qt.size (300, 300)
    }

    // album art
        Rectangle {
            y: 30
            x: 15
            width: 100
            height: 100
            color: "#1b3c44"
            opacity: 0.8
        }
        Rectangle {
            y: 25
            x: 10
            width: 100
            height: 100
            color: "#2F6573"

            Image {
                anchors.fill: parent
                source: "file:///tmp/quickshell_art.png?" + raiz.artVersion
                fillMode: Image.PreserveAspectCrop
                sourceSize: Qt.size(100, 100)
                cache: false
                asynchronous: true
            }
        }


        // botones multimedia

        Rectangle {
            width: 20
            height: 20
            x: 142
            y: 102
            color: "#1b3c44"
            opacity: 0.5
        }
        Rectangle {
            width: 20
            height: 20
            x: 167
            y: 102
            color: "#1b3c44"
            opacity: 0.5
        }
        Rectangle {
            width: 20
            height: 20
            x: 192
            y: 102
            color: "#1b3c44"
            opacity: 0.5
        }
        Rectangle {
            width: 20
            height: 20
            x: 217
            y: 102
            color: "#1b3c44"
            opacity: 0.5
        }

        
        Rectangle {
            color: mouseAnterior.pressed ? "#2F6573"
                 : mouseAnterior.containsMouse ? "#3A7584"
                 : "#4E8D9C"
            width: 20
            height: 20
            x: 140
            y: 100

            Text {
                anchors.centerIn: parent
                text: "⏮"
                color: "white"
                font.pixelSize: 9
            }

            MouseArea {
                id: mouseAnterior
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["playerctl", "previous"])
            }
        }
        
        Rectangle {
            color: mousePausado.pressed ? "#2F6573"
                 : mousePausado.containsMouse ? "#3A7584"
                 : "#4E8D9C"
            width: 20
            height: 20
            x: 165
            y: 100
            
            Text {
                anchors.centerIn: parent
                text: "⏹"
                color: "white"
                font.pixelSize: 9
            }

            MouseArea {
                id: mousePausado
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["playerctl", "pause"])
            }
        }

        Rectangle {
            color: mousePlayPausa.pressed ? "#2F6573"
                 : mousePlayPausa.containsMouse ? "#3A7584"
                 : "#4E8D9C"
            width: 20
            height: 20
            x: 190
            y: 100
            
        Text {
            anchors.centerIn: parent
            text: raiz.reproduciendo ? "⏸" : "▶"
            color: "white"
            font.pixelSize: 9
        }
        
        MouseArea {
            id: mousePlayPausa
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
            Quickshell.execDetached(["playerctl", "play-pause"])
            raiz.reproduciendo = !raiz.reproduciendo
        }
        }

        }

        Rectangle {
            color: mouseSiguiente.pressed ? "#2F6573"
                 : mouseSiguiente.containsMouse ? "#3A7584"
                 : "#4E8D9C"
            width: 20
            height: 20
            x: 215
            y: 100

            Text {
                anchors.centerIn: parent
                text: "⏭"
                color: "white"
                font.pixelSize: 9
            }

            MouseArea {
                id: mouseSiguiente
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["playerctl", "next"])
            }
        }

        // botones de volumen

        Rectangle {
            width: 20
            height: 20
            x: 274
            y: 42
            color: "#1b3c44"
            opacity: 0.8
        }
        Rectangle {
            width: 20
            height: 20
            x: 274
            y: 102
            color: "#1b3c44"
            opacity: 0.8
        }

        Rectangle {
            color: mouseBajar.pressed ? "#2F6573"
                 : mouseBajar.containsMouse ? "#3A7584"
                 : "#4E8D9C"
            width: 20
            height: 20
            y: 100
            x: 272
        
            Text {
                anchors.centerIn: parent
                text: "-"
                color: "white"
                font.pixelSize: 30
            }

            MouseArea {
                id: mouseBajar
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", "5%-"])
            }
        }

        Rectangle {
            color: mouseSubir.pressed ? "#2F6573"
                 : mouseSubir.containsMouse ? "#3A7584"
                 : "#4E8D9C"
            width: 20
            height: 20
            y: 40
            x: 272
        Text {
            anchors.centerIn: parent
            text: "+"
            color: "white"
            font.pixelSize: 30
        }        
            MouseArea {
                id: mouseSubir
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["wpctl", "set-volume", "-l", "1.0", "@DEFAULT_AUDIO_SINK@", "5%+"])
            }
        }

        Rectangle {
            color: "#123458"
            width: 5
            height: 80
            y: 40
            x: 260
            radius: 5
            clip: true

            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: parent.height * Math.min(raiz.volumen, 1)
                radius: 5
                //color: raiz.silenciado ? "gray" : "#D1E8E2"
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "white" }
                    GradientStop { position: 1.0; color: "#6bb0be" }
                }

                Behavior on height { NumberAnimation { duration: 100 } }
            }
        }

        // barra de aplicación

        Rectangle {
            anchors.margins: 10
            width: 300
            height: 20
            color: "#9ED3DC"

        Text {
	        anchors.left: parent.left
            anchors.top: parent.top
            anchors.margins: 3
	        text: "Now playing..."
            font.pixelSize: 10
            font.family: "Hurmit Nerd Font"
            color: "#123458"
	    }

        // botones de cerrar y minimizar

            Rectangle {
                // anchors.centerIn: parent
                anchors.verticalCenter: parent.verticalCenter
                x: 280
                y: 1
                width: 13
                height: 13

            Text {
                anchors.centerIn: parent
                font.pixelSize: 10
                text: "X"
            }
            }

            Rectangle {
                //anchors.centerIn: parent
                anchors.verticalCenter: parent.verticalCenter
                x: 264
                y: 1
                width: 13
                height: 13

            Text {
                anchors.centerIn: parent
                font.pixelSize: 10
                text: "_"
            }
            }
        }

    // Metadata

    Rectangle {
        x: 10
        y: 160
        width: 280
        height: 20
        radius: 8
        color: "#9ED3DC"
        clip: true
        gradient: Gradient {
                    GradientStop { position: 0.0; color: "white" }
                    GradientStop { position: 1.0; color: "#9ED3DC" }
                }

        // $$$$$$$$$$$$$$$$$$$$$$$$$$$$

    Item {
        id: raiz
        property string titulo: ""
        property string artista: ""
        property string album: ""
        property int artVersion: 0
        property real volumen: 0
        property bool silenciado: false
        property real posicion: 0    // segundos
        property real duracion: 0    // segundos
        property bool reproduciendo: false

        onTituloChanged: procArte.running = true

    // play-pause

    Process {
        id: procEstado
        command: ["playerctl", "-a", "status"]

        stdout: StdioCollector {
        onStreamFinished: raiz.reproduciendo = this.text.indexOf("Playing") !== -1
        }
    }

    Timer {
        interval: 300
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!procEstado.running) procEstado.running = true
    }

    //para los timestamps
        function formatear(segundos) {
            var s = Math.max(0, Math.floor(segundos))
            var m = Math.floor(s / 60)
            var r = s % 60
            return (m < 10 ? "0" : "") + m + ":" + (r < 10 ? "0" : "") + r
        }

        Process {
            id: procTiempo
            command: ["playerctl", "metadata", "--format", "{{position}};{{mpris:length}}"]

            stdout: StdioCollector {
            onStreamFinished: {
                var partes = this.text.trim().split(";")
                raiz.posicion = (parseFloat(partes[0]) || 0) / 1000000
                raiz.duracion = (parseFloat(partes[1]) || 0) / 1000000
            }
            }
        }

        Timer {
            interval: 500
            running: true
            repeat: true
            triggeredOnStart: true
            onTriggered: if (!procTiempo.running) procTiempo.running = true
        }

    //portada album

    Process {
        id: procArte
        command: ["bash", "/home/cosmoss/scripts/reproductor/arte.sh"]
        onExited: raiz.artVersion++
    }
    
    // nombre Canción

    Process {
        id: titulo
        command: ["bash", "/home/cosmoss/scripts/reproductor/titulo.sh"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: raiz.titulo = this.text.trim()
        }

        stderr: StdioCollector {
            onStreamFinished: if (this.text !== "") console.log("STDERR:", this.text)
        }
    }

    // volumen

    Process {
        id: procVolumen
        command: ["wpctl", "get-volume", "@DEFAULT_AUDIO_SINK@"]

        stdout: StdioCollector {
            onStreamFinished: {
                var partes = this.text.trim().split(" ")
                raiz.volumen = parseFloat(partes[1]) || 0
                raiz.silenciado = this.text.indexOf("[MUTED]") !== -1
            }
        }
    }

    Timer {
        interval: 300
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!procVolumen.running) procVolumen.running = true
    }

    // Equivale al "interval" de Waybar

        Timer {
            interval: 1000
            running: true
            repeat: true
            triggeredOnStart: true

            onTriggered: {
            if (!titulo.running) titulo.running = true
            if (!artista.running) artista.running = true
            if (!album.running) album.running = true
            }
        }

        Text {
            text: raiz.titulo
            color: raiz.clase === "paused" ? "gray" : "#123458"
            font.family: "Hurmit Nerd Font"
            font.pixelSize: 12
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.margins: 2
        }
    }
    }
    
// nombre artista

    Rectangle {
        x: 10
        y: 200
        width: 280
        height: 20
        color: "#9ED3DC"
        clip: true
        radius: 8
        gradient: Gradient {
                    GradientStop { position: 0.0; color: "white" }
                    GradientStop { position: 1.0; color: "#9ED3DC" }
                }

    Item {
    
        Process {
            id: artista
            command: ["bash", "/home/cosmoss/scripts/reproductor/artista.sh"]
            running: true

            stdout: StdioCollector {
                onStreamFinished: raiz.artista = this.text.trim()
            }

            stderr: StdioCollector {
                onStreamFinished: if (this.text !== "") console.log("STDERR:", this.text)
            }
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            triggeredOnStart: true
    
            onTriggered: {
                if (!titulo.running) titulo.running = true
                if (!artista.running) artista.running = true
                if (!album.running) album.running = true
            }
        }

        Text {
            text: raiz.artista
            color: raiz.clase === "paused" ? "gray" : "#123458"
            font.family: "Hurmit Nerd Font"
            font.pixelSize: 12
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.margins: 2
        }
    }
}

// nombre album

        Rectangle {
            x: 10
            y: 240
            width: 280
            height: 20
            gradient: Gradient {
                    GradientStop { position: 0.0; color: "white" }
                    GradientStop { position: 1.0; color: "#9ED3DC" }
                }
            radius: 8
            clip: true

            Item {

    Process {
            id: album
            command: ["bash", "/home/cosmoss/scripts/reproductor/album.sh"]
            running: true

            stdout: StdioCollector {
            onStreamFinished: raiz.album = this.text.trim()
            }

            stderr: StdioCollector {
            onStreamFinished: if (this.text !== "") console.log("STDERR:", this.text)
            }
    }

        Timer {
            interval: 1000
            running: true
            repeat: true
            triggeredOnStart: true
    
            onTriggered: {
                if (!titulo.running) titulo.running = true
                if (!artista.running) artista.running = true
                if (!album.running) album.running = true
            }
        }

        Text {
            text: raiz.album
            color: raiz.clase === "paused" ? "gray" : "#123458"
            font.family: "Hurmit Nerd Font"
            font.pixelSize: 12
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.margins: 2
        }
    }

    }

// futuro cava

Rectangle {
    id: cava
    x: 140
    y: 25
    width: 95
    height: 65
    color: "#123458"
    clip: true

    property int barras: 16
    property var valores: []

    Process {
        command: ["bash", "/home/cosmoss/scripts/reproductor/cava.sh"]
        running: true

        stdout: SplitParser {
            onRead: data => {
                cava.valores = data.split(";").filter(s => s !== "").map(Number)
            }
        }
    }

    Row {
        anchors.fill: parent
        anchors.margins: 3
        spacing: 1
        Behavior on height { NumberAnimation { duration: 60 } }

        Repeater {
            model: cava.barras

            Rectangle {
                required property int index
                width: (cava.width - 6 - (cava.barras - 1)) / cava.barras
                height: Math.max(1, (cava.valores[index] || 0) / 100 * (cava.height - 6))
                anchors.bottom: parent.bottom
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#9ED3DC" }
                    GradientStop { position: 1.0; color: "#3A7584" }
                }
            }
        }
    }
}

// textos

        Text {
            text: "Canción"
            x: 10
            y: 145
            font.pixelSize: 10
            font.family: "Hurmit Nerd Font"
            color: "White"
        }

        Text {
            text: "Artista"
            x: 10
            y: 185
            font.pixelSize: 10
            font.family: "Hurmit Nerd Font"
            color: "white"
        }

        Text {
            text: "Álbum"
            x: 10
            y: 225
            font.pixelSize: 10
            font.family: "Hurmit Nerd Font"
            color: "white"
        }

// timestamps

        Rectangle {
            color: "#D1E8E2"
            height: 10
            radius: 8
            width: 210
            anchors.horizontalCenter: parent.horizontalCenter
            y: 275

            Rectangle {
                height: parent.height
                radius: 8
                width: raiz.duracion > 0
                       ? parent.width * Math.min(raiz.posicion / raiz.duracion, 1)
                     : 0
            color: "#123458"

            Behavior on width { NumberAnimation { duration: 500 } }
            }
        }

        Text {
            text: raiz.formatear(raiz.posicion)
            x: 10
            y: 275
            font.pixelSize: 8
            font.family: "Hurmit Nerd Font"
            color: "#123458"
        }
        Text {
            text: raiz.formatear(raiz.duracion)
            x: 263
            y: 275
            font.pixelSize: 8
            font.family: "Hurmit Nerd Font"
            color: "#123458"
        }        
    
    }
}