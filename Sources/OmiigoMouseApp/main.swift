import SwiftUI
import AppKit

@main
struct OmiigoMouseApp: App {
    var body: some Scene {
        WindowGroup("omiigo-mouse") {
            RootView()
        }
        .windowResizability(.contentSize)
        .defaultSize(width: 1100, height: 700)
    }
}
