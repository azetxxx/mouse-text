import Foundation

struct GestureResolver {
    private let selectionThreshold: Double = 34

    func resolve(from anchor: Point, to cursor: Point, slots: [LetterSlot], hitRadius: Double) -> GestureResult {
        let vector = Vector(dx: cursor.x - anchor.x, dy: cursor.y - anchor.y)

        guard vector.magnitude > selectionThreshold else {
            return .none
        }

        guard let hit = hitSlot(from: anchor, to: cursor, slots: slots, hitRadius: hitRadius) else {
            return .none
        }

        return .letter(hit.letter)
    }

    func hitSlot(from anchor: Point, to cursor: Point, slots: [LetterSlot], hitRadius: Double) -> LetterSlot? {
        let vector = Vector(dx: cursor.x - anchor.x, dy: cursor.y - anchor.y)
        guard vector.magnitude > selectionThreshold else { return nil }

        return slots.first(where: { slot in
            distance(slot.position, cursor) <= hitRadius
        })
    }

    private func distance(_ a: Point, _ b: Point) -> Double {
        let dx = a.x - b.x
        let dy = a.y - b.y
        return sqrt((dx * dx) + (dy * dy))
    }
}
