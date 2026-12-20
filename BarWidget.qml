import QtQuick
import qs.Ui

BarWidget {
    id: root

    moduleName: "io.github.nasarrr1.prayer-times"

    implicitWidth: 100
    implicitHeight: barSize

    Text {
        anchors.centerIn: parent
        text: "Prayer Times"
        color: "white"
    }
}
