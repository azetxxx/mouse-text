import Foundation

struct Point: Equatable {
    var x: Double
    var y: Double

    static let zero = Point(x: 0, y: 0)

    func offset(dx: Double, dy: Double) -> Point {
        Point(x: x + dx, y: y + dy)
    }
}

struct Vector {
    var dx: Double
    var dy: Double

    var magnitude: Double {
        sqrt((dx * dx) + (dy * dy))
    }

    var angleRadians: Double {
        atan2(dy, dx)
    }
}
