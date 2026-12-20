@testable import HomeFeatureV2
import XCTest

final class FeedViewLayerTests: XCTestCase {
    func testUploadControlsAreLayeredAboveFeedGrid() throws {
        let view = makeView()

        let cameraButtonIndex = try XCTUnwrap(view.subviews.firstIndex(of: view.cameraBtn))
        let bubbleViewIndex = try XCTUnwrap(view.subviews.firstIndex(of: view.bubbleView))
        let collectionViewIndex = try XCTUnwrap(view.subviews.firstIndex(of: view.collectionView))

        XCTAssertGreaterThan(cameraButtonIndex, collectionViewIndex)
        XCTAssertGreaterThan(bubbleViewIndex, collectionViewIndex)
    }

    func testCameraButtonReceivesTouchAboveFeedGrid() throws {
        let view = makeView()

        let hitView = try XCTUnwrap(view.hitTest(view.cameraBtn.center, with: nil))

        XCTAssertTrue(hitView.isDescendant(of: view.cameraBtn))
    }

    func testBubblePassesTouchToFeedGrid() throws {
        let view = makeView()

        let hitView = try XCTUnwrap(view.hitTest(view.bubbleView.center, with: nil))

        XCTAssertTrue(hitView.isDescendant(of: view.collectionView))
    }

    func testLastRowCanScrollAboveUploadControls() {
        let view = makeView()

        let controlsHeight = view.bounds.maxY - view.bubbleView.frame.minY

        XCTAssertGreaterThan(controlsHeight, 0)
        XCTAssertGreaterThanOrEqual(
            view.collectionView.contentInset.bottom + view.safeAreaInsets.bottom,
            controlsHeight
        )
    }

    func testFeedHasNoBottomInsetWhenUploadControlsAreHidden() {
        let view = makeView(hidesUploadControls: true)

        XCTAssertEqual(view.collectionView.contentInset.bottom, 0)
    }

    private func makeView(hidesUploadControls: Bool = false) -> FeedView {
        let view = FeedView(frame: CGRect(x: 0, y: 0, width: 390, height: 844))
        view.cameraBtn.isHidden = hidesUploadControls
        view.bubbleView.isHidden = hidesUploadControls
        view.layoutIfNeeded()
        return view
    }
}
