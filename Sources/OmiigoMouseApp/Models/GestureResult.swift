import Foundation

enum GestureResult: Equatable {
    case none
    case letter(String)
    case command(InputCommand)
}

enum InputCommand: String, Equatable {
    case space
    case enter
}
