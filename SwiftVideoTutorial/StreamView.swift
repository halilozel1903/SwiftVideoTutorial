import AVKit
import SwiftUI

/// Lesson 2: plays a stream from the internet with HTTP Live Streaming.
struct StreamView: View {
    // Tears of Steel, (CC) Blender Foundation, mango.blender.org
    @State private var player = AVPlayer(
        url: URL(string: "https://storage.googleapis.com/shaka-demo-assets/tos/hls.m3u8")!
    )
    @State private var error: String?

    var body: some View {
        Lesson(
            title: "Video from a stream",
            text: "An HLS playlist lists the video in several qualities, cut into short pieces. `AVPlayer` loads them one after another and changes the quality with the connection."
        ) {
            VideoPlayer(player: player)
                .overlay {
                    if let error {
                        Text(error).foregroundStyle(.white).padding()
                    }
                }
                .onDisappear { player.pause() }
        }
        .task {
            // The status tells when the stream is ready, or why it is not.
            guard let item = player.currentItem else { return }
            for await status in item.publisher(for: \.status).values where status == .failed {
                error = item.error?.localizedDescription ?? "The stream could not be loaded."
            }
        }
    }
}

#Preview {
    StreamView()
}
