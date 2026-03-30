import SwiftUI

struct OverlayWindowView: View {
    let windowCoordinator: OverlayWindowCoordinator

    @State private var model = AppModel()
    @State private var orchestrator: InputOrchestrator?
    @State private var lastHandledCommitVersion: Int = 0

    var body: some View {
        ZStack {
            if model.isInputModeActive, let windowOrigin = windowCoordinator.windowOrigin() {
                ArcOverlayView(model: model, windowOrigin: windowOrigin, overlaySize: windowCoordinator.overlaySize)
                    .transition(.opacity)
                    .onAppear {
                        model.handleCursor(withWindowOrigin: windowOrigin, overlaySize: windowCoordinator.overlaySize)
                    }
                    .onChange(of: model.globalCursor) { _, _ in
                        model.handleCursor(withWindowOrigin: windowOrigin, overlaySize: windowCoordinator.overlaySize)
                    }
            } else {
                idleView
            }
        }
        .background(Color.clear)
        .onAppear {
            let orchestrator = InputOrchestrator(
                model: model,
                currentGlobalCursor: { windowCoordinator.currentGlobalCursor() }
            )
            orchestrator.start()
            self.orchestrator = orchestrator
        }
        .onDisappear {
            orchestrator?.stop()
        }
        .onChange(of: model.isInputModeActive) { _, isActive in
            if isActive {
                windowCoordinator.moveNearGlobalPoint(model.globalAnchor)
            }
        }
        .onChange(of: model.commitVersion) { _, newValue in
            guard newValue != lastHandledCommitVersion else { return }
            lastHandledCommitVersion = newValue
            windowCoordinator.moveNearGlobalPoint(model.globalAnchor)
        }
    }

    private var idleView: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("omiigo-mouse")
                .font(.system(size: 22, weight: .semibold))
            Text(model.statusText)
                .foregroundStyle(.secondary)
            Text("Hotkey: ⌥ Space")
                .foregroundStyle(.secondary)
            Button(model.isInputModeActive ? "Deactivate input mode" : "Activate input mode") {
                if model.isInputModeActive {
                    model.deactivate()
                } else {
                    orchestrator?.activateInputMode()
                }
            }
            .buttonStyle(.borderedProminent)
            Text("Preview follows cursor. Hit zones now use the same local coordinates as the UI.")
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .background(Color.black.opacity(0.72))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding(20)
    }
}
