import QtQuick
import qs.Ui
import qs.Commons
import "PrayerTimes.js" as PrayerTimes

BarWidget {
    id: root

    moduleName: "io.github.nasarrr1.prayer-times"

    implicitWidth: button.implicitWidth
    implicitHeight: barSize

    readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
    readonly property color dim: Qt.darker(foreground, 1.55)
    readonly property color fainter: Qt.darker(foreground, 2.1)
    readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family

    property var prayerTimes: ({
        fajr: "--:--",
        dhuhr: "--:--",
        asr: "--:--",
        maghrib: "--:--",
        isha: "--:--"
    })

    property string nextPrayerName: "—"
    property string nextPrayerTime: "--:--"
    property string countdown: "--:--:--"
    property bool opened: false

    function mixColors(base, foreground, amount) {
        return Qt.rgba(
            base.r * (1 - amount) + foreground.r * amount,
            base.g * (1 - amount) + foreground.g * amount,
            base.b * (1 - amount) + foreground.b * amount,
            base.a
        )
    }

    readonly property color cardColor: mixColors(
        Commons.Color.popups.background,
        foreground,
        0.10
    )

    readonly property color featuredColor: mixColors(
        Commons.Color.popups.background,
        foreground,
        0.16
    )

    function updateNextPrayer() {
        const now = new Date()
        const next = PrayerTimes.getNextPrayer(root.prayerTimes, now)

        root.nextPrayerName = next.name
        root.nextPrayerTime = next.time
        root.countdown = PrayerTimes.getCountdown(next.target, now)
    }

    function togglePanel() {
        opened = !opened
    }

    Component.onCompleted: {
        PrayerTimes.fetchPrayerTimes(function(times) {
            root.prayerTimes = times
            root.updateNextPrayer()
        })
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.updateNextPrayer()
    }

    WidgetButton {
        id: button
        anchors.fill: parent
        bar: root.bar
        text: "󰖔"
        fontSize: Style.font.body
        centerFigures: false
        horizontalMargin: 2.5
        tooltipText: "Prayer Times"

        onPressed: function(button) {
            root.togglePanel()
        }
    }

    Panel {
        id: panel

        moduleName: root.moduleName
        ipcTarget: root.moduleName
        manageIpc: false

        property var anchorItem: button
        property var hostWidget: root

        function open() {
            root.opened = true
        }

        function close() {
            root.opened = false
        }

        KeyboardPanel {
            id: keyboardPanel

            anchorItem: panel.anchorItem
            owner: panel
            bar: root.bar
            open: root.opened

            contentWidth: Style.space(300)
            contentHeight: Style.space(380)

            Column {
                anchors.fill: parent
                spacing: Style.space(8)

                // Header
                Column {
                    spacing: Style.space(2)

                    Text {
                        text: "Prayer Times"
                        color: root.foreground
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.subtitle
                        font.weight: Font.DemiBold
                    }

                    Text {
                        text: "Shebin El-Kom"
                        color: root.dim
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.caption
                    }
                }

                // Featured next-prayer card
                Rectangle {
                    width: parent.width
                    height: Style.space(76)
                    radius: Style.cornerRadius
                    color: root.featuredColor

                    Column {
                        anchors.fill: parent
                        anchors.margins: Style.space(12)
                        spacing: Style.space(3)

                        Text {
                            text: "NEXT PRAYER"
                            color: root.fainter
                            font.family: root.fontFamily
                            font.pixelSize: Style.font.caption
                            font.weight: Font.DemiBold
                        }

                        Item {
                            width: parent.width
                            height: Math.max(
                                prayerName.implicitHeight,
                                prayerTime.implicitHeight
                            )

                            Text {
                                id: prayerName

                                anchors.left: parent.left
                                anchors.right: prayerTime.left
                                anchors.rightMargin: Style.space(8)
                                anchors.verticalCenter: parent.verticalCenter

                                text: root.nextPrayerName
                                color: root.foreground
                                font.family: root.fontFamily
                                font.pixelSize: Style.font.heading
                                font.weight: Font.DemiBold
                                elide: Text.ElideRight
                            }

                            Text {
                                id: prayerTime

                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter

                                text: PrayerTimes.formatTime12(root.nextPrayerTime)
                                color: root.foreground
                                font.family: root.fontFamily
                                font.pixelSize: Style.font.heading
                                font.weight: Font.DemiBold
                            }
                        }

                        Text {
                            text: root.countdown + " remaining"
                            color: root.dim
                            font.family: root.fontFamily
                            font.pixelSize: Style.font.caption
                        }
                    }
                }

                // Daily prayer schedule
                Repeater {
                    model: [
                        { name: "Fajr", key: "fajr" },
                        { name: "Dhuhr", key: "dhuhr" },
                        { name: "Asr", key: "asr" },
                        { name: "Maghrib", key: "maghrib" },
                        { name: "Isha", key: "isha" }
                    ]

                    delegate: Rectangle {
                        required property var modelData

                        width: parent.width
                        height: Style.space(36)
                        radius: Style.cornerRadius
                        color: root.cardColor

                        Row {
                            anchors.fill: parent
                            anchors.leftMargin: Style.spacing.rowPaddingX
                            anchors.rightMargin: Style.spacing.rowPaddingX

                            Text {
                                anchors.verticalCenter: parent.verticalCenter

                                text: modelData.name
                                color: root.foreground
                                font.family: root.fontFamily
                                font.pixelSize: Style.font.subtitle
                                font.weight: Font.DemiBold
                            }

                            Text {
                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter

                                text: PrayerTimes.formatTime12(
                                    root.prayerTimes[modelData.key] || "--:--"
                                )
                                color: root.foreground
                                font.family: root.fontFamily
                                font.pixelSize: Style.font.heading
                                font.weight: Font.DemiBold
                            }
                        }
                    }
                }
            }
        }
    }
}
