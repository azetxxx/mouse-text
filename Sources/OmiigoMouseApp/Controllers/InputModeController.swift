import Foundation

final class InputModeController {
    private(set) var isActive = false
    private(set) var anchor = Point.zero

    func activate(at point: Point) {
        isActive = true
        anchor = point
    }

    func reanchor(to point: Point) {
        guard isActive else { return }
        anchor = point
    }

    func deactivate() {
        isActive = false
    }
}
