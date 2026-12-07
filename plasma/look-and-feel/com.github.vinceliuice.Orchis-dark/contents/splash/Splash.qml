/*
 *   Copyright 2014 Marco Martin <mart@kde.org>
 *
 *   SPDX-License-Identifier: GPL-2.0-or-later
 */

import QtQuick

Image {
    id: root
    source: "images/background.jpg"
    fillMode: Image.PreserveAspectCrop

    property int stage

    onStageChanged: {
        if (stage == 1) {
            introAnimation.running = true
        }
    }

    Image {
        id: topRect
        anchors.horizontalCenter: parent.horizontalCenter
        y: root.height
        source: "images/rectangle.svg"

        Image {
            source: "images/kde.svg"
            anchors.centerIn: parent
        }

        Rectangle {
            radius: 2
            color: "#9f81d0"
            anchors {
                bottom: parent.bottom
                bottomMargin: 35
                horizontalCenter: parent.horizontalCenter
            }
            height: 4
            width: 200

            Rectangle {
                radius: 2
                anchors {
                    left: parent.left
                    top: parent.top
                    bottom: parent.bottom
                }
                width: Math.max(0, (parent.width / 6) * (stage - 1))
                color: "#ffffff"
                Behavior on width {
                    PropertyAnimation {
                        duration: 250
                        easing.type: Easing.InOutQuad
                    }
                }
            }
        }
    }

    PropertyAnimation {
        id: introAnimation
        running: false
        property: "y"
        target: topRect
        to: root.height / 3
        duration: 1000
        easing.type: Easing.InOutBack
        easing.overshoot: 1.0
    }
}
