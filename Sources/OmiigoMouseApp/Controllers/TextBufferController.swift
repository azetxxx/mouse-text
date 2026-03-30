import Foundation

final class TextBufferController {
    private(set) var text: String = ""

    func apply(_ result: GestureResult) {
        switch result {
        case .none:
            break
        case let .letter(value):
            text.append(value)
        case let .command(command):
            switch command {
            case .space:
                text.append(" ")
            case .enter:
                text.append("\n")
            }
        }
    }
}
