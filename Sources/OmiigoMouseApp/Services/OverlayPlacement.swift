import AppKit

struct OverlayPlacement {
    func biasedAnchor(cursor: Point, canvasSize: CGSize, in visibleFrame: CGRect) -> Point {
        let preferredX = min(max(cursor.x + 120, 220), visibleFrame.width - 220)
        let preferredY = min(max(cursor.y, 180), visibleFrame.height - 180)
        return Point(x: preferredX, y: preferredY)
    }
}
