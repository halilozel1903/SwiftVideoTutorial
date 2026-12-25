import XCTest

final class LessonTests: AppTestCase {
    func testFile() throws {
        app.tabBars.buttons["File"].tap()
        waitFor(app.staticTexts["Video from a file"])
        play()
        sleep(3)
        try screenshot("file")
    }

    func testStream() throws {
        app.tabBars.buttons["Stream"].tap()
        waitFor(app.staticTexts["Video from a stream"])
        play()
        sleep(35) // the film starts with a black picture
        try screenshot("stream")
    }

    func testYouTube() throws {
        app.tabBars.buttons["YouTube"].tap()
        waitFor(app.staticTexts["Video from YouTube"])
        waitFor(app.webViews.firstMatch)
        let title = app.webViews.links.containing(NSPredicate(format: "label CONTAINS 'Big Buck Bunny'")).firstMatch
        if !title.waitForExistence(timeout: 90) {
            // A snapshot stays the same while the page changes.
            let shown = labels(in: try app.webViews.firstMatch.snapshot())
            XCTFail("The player shows: \(shown.joined(separator: " | "))")
        }
        sleep(3)
        try screenshot("youtube")
    }

    private func labels(in element: any XCUIElementSnapshot) -> [String] {
        (element.label.isEmpty ? [] : [element.label]) + element.children.flatMap(labels)
    }

    /// Taps the play button of the system controls.
    private func play() {
        let button = app.buttons["Play/Pause"]
        if !button.waitForExistence(timeout: 5) {
            app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.2)).tap()
        }
        waitFor(button)
        button.tap()
    }
}
