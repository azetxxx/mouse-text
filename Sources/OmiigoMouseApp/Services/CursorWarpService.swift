import AppKit
import CoreGraphics

struct CursorWarpService {
    func warp(to point: Point) {
        let cgPoint = CGPoint(x: point.x, y: point.y)
        CGWarpMouseCursorPosition(cgPoint)
        CGAssociateMouseAndMouseCursorPosition(boolean_t(1))
    }
}
