import CoreGraphics
import Testing
@testable import TVCore

@Test func swipeHistoryAddsCrossedCardsWithoutSelectingTheBoundingRectangle() {
    let frames = ["a": CGRect(x: 0, y: 0, width: 10, height: 10),
                  "b": CGRect(x: 20, y: 20, width: 10, height: 10),
                  "untouched": CGRect(x: 20, y: 0, width: 10, height: 10)]
    var selected: Set<String> = ["previous"]
    var swipe = HistorySwipeSelection(start: CGPoint(x: 5, y: 5), adding: true)
    swipe.visit(CGPoint(x: 25, y: 25), frames: frames, eligible: Set(frames.keys), selected: &selected)
    #expect(selected == ["a", "b", "previous"])
    swipe.visit(CGPoint(x: 5, y: 5), frames: frames, eligible: Set(frames.keys), selected: &selected)
    #expect(selected == ["a", "b", "previous"])
}

@Test func swipeHistoryBeginsOnlyWhenTheDragIsSideways() {
    #expect(HistorySwipeSelection.begins(along: CGPoint(x: 40, y: 10)))
    #expect(HistorySwipeSelection.begins(along: CGPoint(x: -40, y: 12)))
    #expect(!HistorySwipeSelection.begins(along: CGPoint(x: 10, y: 40)))
    #expect(!HistorySwipeSelection.begins(along: CGPoint(x: 8, y: -36)))
    #expect(!HistorySwipeSelection.begins(along: CGPoint(x: 20, y: 20)))
    #expect(!HistorySwipeSelection.begins(along: .zero))
}

@Test func swipeHistoryRemovesAndIgnoresStaleFrames() {
    let frames = ["a": CGRect(x: 0, y: 0, width: 10, height: 10),
                  "b": CGRect(x: 20, y: 0, width: 10, height: 10),
                  "hidden": CGRect(x: 40, y: 0, width: 10, height: 10)]
    var selected: Set<String> = ["a", "b", "hidden"]
    var swipe = HistorySwipeSelection(start: CGPoint(x: 5, y: 5), adding: false)
    swipe.visit(CGPoint(x: 45, y: 5), frames: frames, eligible: ["a", "b"], selected: &selected)
    #expect(selected == ["hidden"])
    swipe.visit(CGPoint(x: 5, y: 5), frames: frames, eligible: ["a", "b"], selected: &selected)
    #expect(selected == ["hidden"])
}
