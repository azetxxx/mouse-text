import AppKit

final class GlobalMouseMonitor {
    private var moveMonitor: Any?
    private let onMove: (Point) -> Void

    init(onMove: @escaping (Point) -> Void) {
        self.onMove = onMove
    }

    func start() {
        guard moveMonitor == nil else { return }

        moveMonitor = NSEvent.addGlobalMonitorForEvents(matching: [.mouseMoved, .leftMouseDragged, .rightMouseDragged]) { [weak self] _ in
            guard let self else { return }
            let location = NSEvent.mouseLocation
            self.onMove(Point(x: location.x, y: location.y))
        }
    }

    func stop() {
        if let moveMonitor {
            NSEvent.removeMonitor(moveMonitor)
            self.moveMonitor = nil
        }
    }
}
