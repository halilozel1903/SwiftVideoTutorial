# Swift Video Tutorial

[![CI](https://github.com/halilozel1903/SwiftVideoTutorial/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/SwiftVideoTutorial/actions/workflows/ci.yml)

Three ways to play a video in a SwiftUI app: from a file, from a stream and from YouTube. Each one is a tab with its own short source file.

| From a file | From a stream | From YouTube |
| :---: | :---: | :---: |
| <img src="docs/screenshots/file.png" width="220" alt="From a file"> | <img src="docs/screenshots/stream.png" width="220" alt="From a stream"> | <img src="docs/screenshots/youtube.png" width="220" alt="From YouTube"> |

## Lessons

| | Lesson | What it shows |
| :---: | :--- | :--- |
| 1 | [Video from a file](SwiftVideoTutorial/LocalVideoView.swift) | A video in the app bundle, played with `AVPlayer` and the system controls of `VideoPlayer` |
| 2 | [Video from a stream](SwiftVideoTutorial/StreamView.swift) | An HLS stream that adapts to the connection, and what to do when it fails |
| 3 | [Video from YouTube](SwiftVideoTutorial/YouTubeView.swift) | YouTube's embedded player in a `WKWebView`, playing inline |

## Good to know

- `AVPlayer` plays one item at a time. `replaceCurrentItem(with:)` changes it, and `AVQueuePlayer` plays several in a row.
- `AVAsset` describes a video: its length, its tracks. `AVPlayerItem` adds what changes while it plays, such as the current time and the status.
- With the default audio session, a video has no sound when the phone is on silent. The app sets the `.playback` category.
- YouTube shows error 153 when an app does not say who it is. The web view loads its page with the bundle identifier as the address, as [YouTube asks](https://developers.google.com/youtube/terms/required-minimum-functionality).

## Requirements

- iOS 17 or later
- Xcode 27, Swift 6

Open `SwiftVideoTutorial.xcodeproj` and run it.

## Videos

- [Tears of Steel](https://mango.blender.org), (CC) Blender Foundation, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/). The file in the app is a 14-second excerpt.
- [Big Buck Bunny](https://peach.blender.org), (CC) Blender Foundation, on YouTube.

## Support

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

[MIT](LICENSE) for the code
