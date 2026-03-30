import Foundation

enum LetterSide: String {
    case left
    case right
}

struct LetterSlot: Identifiable {
    let id: String
    let letter: String
    let side: LetterSide
    let order: Int
    let position: Point
}
