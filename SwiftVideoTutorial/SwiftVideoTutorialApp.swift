import AVFoundation
import SwiftUI

@main
struct SwiftVideoTutorialApp: App {
    init() {
        // Plays the sound even when the phone is on silent, as video apps do.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
    }

    var body: some Scene {
        WindowGroup {
            TabView {
                LocalVideoView()
                    .tabItem { Label("File", systemImage: "doc.fill") }
                StreamView()
                    .tabItem { Label("Stream", systemImage: "antenna.radiowaves.left.and.right") }
                YouTubeView()
                    .tabItem { Label("YouTube", systemImage: "play.rectangle.fill") }
            }
        }
    }
}
