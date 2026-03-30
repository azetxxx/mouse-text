import AppKit

@MainActor
final class InputOrchestrator {
    let model: AppModel
    private let currentGlobalCursor: () -> Point
    private lazy var hotkeyMonitor = GlobalHotkeyMonitor { [weak self] in
        self?.toggleInputMode()
    }
    private lazy var mouseMonitor = GlobalMouseMonitor(
        onMove: { [weak self] point in
            self?.handleGlobalMove(point)
        }
    )

    init(
        model: AppModel,
        currentGlobalCursor: @escaping () -> Point
    ) {
        self.model = model
        self.currentGlobalCursor = currentGlobalCursor
    }

    func start() {
        hotkeyMonitor.start()
        mouseMonitor.start()
    }

    func stop() {
        hotkeyMonitor.stop()
        mouseMonitor.stop()
    }

    func toggleInputMode() {
        if model.isInputModeActive {
            model.deactivate()
        } else {
            activateInputMode()
        }
    }

    func activateInputMode() {
        let point = currentGlobalCursor()
        model.activate(at: point)
    }

    private func handleGlobalMove(_ point: Point) {
        model.setGlobalCursor(point)
    }
}
