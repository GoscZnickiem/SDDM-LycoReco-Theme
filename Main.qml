import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import QtQuick.Effects
import QtMultimedia

import "components"

Item {
	width: Screen.width
	height: Screen.height

	MediaPlayer {
		id: player
		source: Qt.resolvedUrl(config.Background)
		loops: MediaPlayer.Infinite

		audioOutput: null
		videoOutput: videoOutput

		autoPlay: true
	}

	VideoOutput {
		id: videoOutput
		anchors.fill: parent
	}
}
