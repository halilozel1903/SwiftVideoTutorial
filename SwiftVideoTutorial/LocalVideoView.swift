import AVKit
import SwiftUI

/// Lesson 1: plays a video file that ships with the app.
struct LocalVideoView: View {
    @State private var player = Bundle.main.url(forResource: "bridge", withExtension: "mp4").map(AVPlayer.init)

    var body: some View {
        Lesson(
            title: "Video from a file",
            text: "The video is part of the app, so it plays without a connection. `Bundle.main` finds the file, and `AVPlayer` plays it."
        ) {
            if let player {
                // VideoPlayer is AVKit's player with the system controls.
                VideoPlayer(player: player)
                    .onDisappear { player.pause() }
            } else {
                ContentUnavailableView("The video is missing", systemImage: "film")
            }
        }
    }
}

/// The layout that the lessons share: the video, a title and what it shows.
struct Lesson<Video: View>: View {
    let title: String
    let text: LocalizedStringKey
    @ViewBuilder let video: Video

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                video
                    .aspectRatio(16 / 9, contentMode: .fit)
                    .background(.black)
                    .clipShape(.rect(cornerRadius: 16))
                Text(title).font(.title2.bold())
                Text(text).foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}

#Preview {
    LocalVideoView()
}
