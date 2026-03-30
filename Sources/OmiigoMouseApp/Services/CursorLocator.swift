import AppKit

struct CursorLocator {
    func currentPositionInMainScreen() -> Point {
        let location = NSEvent.mouseLocation
        guard let screen = NSScreen.main else {
            return Point(x: location.x, y: location.y)
        }

        let flippedY = screen.frame.height - location.y
        return Point(x: location.x, y: flippedY)
    }
}
