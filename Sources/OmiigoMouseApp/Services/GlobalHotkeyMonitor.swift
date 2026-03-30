import AppKit
import Carbon.HIToolbox

final class GlobalHotkeyMonitor {
    private var localMonitor: Any?
    private var globalMonitor: Any?
    private let onToggle: () -> Void

    init(onToggle: @escaping () -> Void) {
        self.onToggle = onToggle
    }

    func start() {
        guard localMonitor == nil, globalMonitor == nil else { return }

        localMonitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] event in
            guard let self else { return event }
            if Self.isToggleEvent(event) {
                self.onToggle()
                return nil
            }
            return event
        }

        globalMonitor = NSEvent.addGlobalMonitorForEvents(matching: .keyDown) { [weak self] event in
            guard let self else { return }
            if Self.isToggleEvent(event) {
                self.onToggle()
            }
        }
    }

    func stop() {
        if let localMonitor {
            NSEvent.removeMonitor(localMonitor)
            self.localMonitor = nil
        }
        if let globalMonitor {
            NSEvent.removeMonitor(globalMonitor)
            self.globalMonitor = nil
        }
    }

    private static func isToggleEvent(_ event: NSEvent) -> Bool {
        let isSpace = event.keyCode == 49
        let isOptionPressed = event.modifierFlags.contains(.option)
        return isSpace && isOptionPressed
    }
}
