import SwiftUI
import AppKit

struct OverlayWindowAccessor: NSViewRepresentable {
    let coordinator: OverlayWindowCoordinator

    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        DispatchQueue.main.async {
            if let window = view.window {
                coordinator.attach(window: window)
                coordinator.moveNearGlobalPoint(coordinator.currentGlobalCursor())
            }
        }
        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        DispatchQueue.main.async {
            if let window = nsView.window {
                coordinator.attach(window: window)
                coordinator.moveNearGlobalPoint(coordinator.currentGlobalCursor())
            }
        }
    }
}
