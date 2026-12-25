import SwiftUI
import WebKit

/// Lesson 3: plays a YouTube video with YouTube's own player.
struct YouTubeView: View {
    var body: some View {
        Lesson(
            title: "Video from YouTube",
            text: "`AVPlayer` cannot play a YouTube address. YouTube's player runs in a `WKWebView` that plays inline."
        ) {
            // Big Buck Bunny, (CC) Blender Foundation, peach.blender.org
            YouTubePlayer(videoID: "aqz-KE-bpKQ")
        }
    }
}

struct YouTubePlayer: UIViewRepresentable {
    let videoID: String

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        // Without this the video opens in full screen on an iPhone.
        configuration.allowsInlineMediaPlayback = true
        let view = WKWebView(frame: .zero, configuration: configuration)
        view.scrollView.isScrollEnabled = false
        view.isOpaque = false
        view.backgroundColor = .black
        view.loadHTMLString(html, baseURL: origin)
        return view
    }

    func updateUIView(_ view: WKWebView, context: Context) {}

    /// YouTube asks apps to say who they are with this address, and shows error 153 without it.
    private var origin: URL? {
        Bundle.main.bundleIdentifier.flatMap { URL(string: "https://\($0.lowercased())") }
    }

    private var html: String {
        """
        <!DOCTYPE html>
        <html>
        <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="referrer" content="strict-origin-when-cross-origin">
        <style>
        html, body { margin: 0; height: 100%; background: black; }
        iframe { width: 100%; height: 100%; border: 0; }
        </style>
        </head>
        <body>
        <iframe src="https://www.youtube.com/embed/\(videoID)?playsinline=1" allowfullscreen></iframe>
        </body>
        </html>
        """
    }
}

#Preview {
    YouTubeView()
}
