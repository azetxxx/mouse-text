import Foundation

struct CursorSample {
    let point: Point
    let timestamp: TimeInterval
}

final class CursorTracker {
    private(set) var lastSample: CursorSample?

    func update(point: Point, timestamp: TimeInterval) -> Vector {
        defer {
            lastSample = CursorSample(point: point, timestamp: timestamp)
        }

        guard let lastSample else {
            return Vector(dx: 0, dy: 0)
        }

        return Vector(
            dx: point.x - lastSample.point.x,
            dy: point.y - lastSample.point.y
        )
    }
}
