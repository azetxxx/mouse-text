import AppKit

@MainActor
final class OverlayWindowCoordinator {
    weak var window: NSWindow?
    let overlaySize = CGSize(width: 1200, height: 820)
    private let anchorInWindow = Point(x: 600, y: 410)

    func attach(window: NSWindow) {
        self.window = window
        configure(window: window)
    }

    func moveNearGlobalPoint(_ globalPoint: Point) {
        guard let window, let screen = screenForPoint(globalPoint) else { return }

        let visible = screen.visibleFrame

        let originX = min(
            max(globalPoint.x - anchorInWindow.x, visible.minX),
            visible.maxX - overlaySize.width
        )

        let originY = min(
            max(globalPoint.y - (overlaySize.height - anchorInWindow.y), visible.minY),
            visible.maxY - overlaySize.height
        )

        window.setFrame(
            CGRect(origin: CGPoint(x: originX, y: originY), size: overlaySize),
            display: true,
            animate: false
        )
    }

    func windowOrigin() -> Point? {
        guard let window else { return nil }
        return Point(x: window.frame.minX, y: window.frame.minY)
    }

    func localAnchorPoint() -> Point {
        anchorInWindow
    }

    func currentGlobalCursor() -> Point {
        let location = NSEvent.mouseLocation
        return Point(x: location.x, y: location.y)
    }

    private func configure(window: NSWindow) {
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = false
        window.level = .floating
        window.styleMask = [.borderless, .fullSizeContentView]
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        window.ignoresMouseEvents = false
        window.isMovableByWindowBackground = false
    }

    private func screenForPoint(_ point: Point) -> NSScreen? {
        let cgPoint = CGPoint(x: point.x, y: point.y)
        return NSScreen.screens.first(where: { NSMouseInRect(cgPoint, $0.frame, false) }) ?? NSScreen.main
    }
}
