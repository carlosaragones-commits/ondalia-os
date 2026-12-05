// Pantalla de carga de Ondalia OS al entrar en el escritorio (sustituye a la de KDE).
import QtQuick

Rectangle {
    id: root
    property int stage

    gradient: Gradient {
        GradientStop { position: 0.0; color: "#001B3E" }
        GradientStop { position: 1.0; color: "#002F6C" }
    }

    Image {
        id: logo
        anchors.centerIn: parent
        source: "images/ondalia-logo.svg"
        sourceSize.width: 160
        sourceSize.height: 160

        SequentialAnimation on opacity {
            running: true
            loops: Animation.Infinite
            NumberAnimation { from: 1.0; to: 0.7; duration: 900; easing.type: Easing.InOutQuad }
            NumberAnimation { from: 0.7; to: 1.0; duration: 900; easing.type: Easing.InOutQuad }
        }
    }
}
