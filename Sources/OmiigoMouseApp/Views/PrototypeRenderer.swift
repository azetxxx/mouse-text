import Foundation

struct PrototypeRenderer {
    func render(anchor: Point, slots: [LetterSlot], selected: GestureResult, text: String) -> String {
        let left = slots.filter { $0.side == .left }
        let right = slots.filter { $0.side == .right }

        var lines: [String] = []
        lines.append("Omiigo Mouse Prototype")
        lines.append("Anchor: (\(Int(anchor.x)), \(Int(anchor.y)))")
        lines.append("Selected: \(describe(selected))")
        lines.append("Text: \(text.isEmpty ? "∅" : text.replacingOccurrences(of: "\n", with: "\\n"))")
        lines.append("")
        lines.append("Left arc / consonants:")
        left.forEach { slot in
            lines.append("  [\(slot.order)] \(slot.letter) @ (\(Int(slot.position.x)), \(Int(slot.position.y)))")
        }
        lines.append("")
        lines.append("Right arc / vowels:")
        right.forEach { slot in
            lines.append("  [\(slot.order)] \(slot.letter) @ (\(Int(slot.position.x)), \(Int(slot.position.y)))")
        }
        return lines.joined(separator: "\n")
    }

    private func describe(_ result: GestureResult) -> String {
        switch result {
        case .none:
            return "none"
        case let .letter(letter):
            return "letter(\(letter))"
        case let .command(command):
            return "command(\(command.rawValue))"
        }
    }
}
