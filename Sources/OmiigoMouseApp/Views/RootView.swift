import SwiftUI

struct RootView: View {
    @State private var coordinator = OverlayWindowCoordinator()

    var body: some View {
        OverlayWindowView(windowCoordinator: coordinator)
            .background(OverlayWindowAccessor(coordinator: coordinator))
            .frame(width: 1200, height: 820)
    }
}
