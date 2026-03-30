import Foundation
import Observation

@Observable
final class AppModel {
    var globalAnchor = Point(x: 500, y: 410)
    var globalCursor = Point(x: 500, y: 410)
    var selected: GestureResult = .none
    var text: String = ""
    var isInputModeActive = false
    var statusText: String = "Press ⌥ Space to toggle input mode"
    var commitVersion: Int = 0

    var hitZoneRadius: Double = 12
    var arcRadius: Double = 137
    var letterSize: Double = 16
    var consonantArcDegrees: Double = 171
    var vowelArcDegrees: Double = 98

    private var lockedSlotID: String?
    private var lastCommitTime: TimeInterval = 0
    private let commitCooldown: TimeInterval = 0.08
    private let releaseDistanceThreshold: Double = 42

    let layoutEngine = LayoutEngine()
    let gestureResolver = GestureResolver()

    func activate(at globalPoint: Point) {
        globalAnchor = globalPoint
        globalCursor = globalPoint
        selected = .none
        lockedSlotID = nil
        lastCommitTime = 0
        isInputModeActive = true
        statusText = "Input mode active"
    }

    func deactivate() {
        isInputModeActive = false
        selected = .none
        lockedSlotID = nil
        statusText = "Input mode inactive"
    }

    func toggle(at globalPoint: Point) {
        if isInputModeActive {
            deactivate()
        } else {
            activate(at: globalPoint)
        }
    }

    func setGlobalCursor(_ point: Point) {
        globalCursor = point
    }

    func handleCursor(withWindowOrigin windowOrigin: Point, overlaySize: CGSize, timestamp: TimeInterval = Date().timeIntervalSinceReferenceDate) {
        guard isInputModeActive else { return }

        let localAnchor = Point(x: overlaySize.width / 2, y: overlaySize.height / 2)
        let localCursor = Point(
            x: globalCursor.x - windowOrigin.x,
            y: overlaySize.height - (globalCursor.y - windowOrigin.y)
        )
        let localSlots = layoutEngine.makeSlots(
            anchor: localAnchor,
            radius: arcRadius,
            consonantArcDegrees: consonantArcDegrees,
            vowelArcDegrees: vowelArcDegrees
        )

        let result = gestureResolver.resolve(from: localAnchor, to: localCursor, slots: localSlots, hitRadius: hitZoneRadius)
        selected = result

        if shouldReleaseLock(at: localCursor, slots: localSlots) {
            lockedSlotID = nil
        }

        guard timestamp - lastCommitTime >= commitCooldown else { return }

        switch result {
        case .none:
            return
        case let .letter(letter):
            guard let slot = gestureResolver.hitSlot(from: localAnchor, to: localCursor, slots: localSlots, hitRadius: hitZoneRadius) else { return }
            guard lockedSlotID != slot.id else { return }
            commit(letter: letter, slotID: slot.id, timestamp: timestamp)
        case .command:
            return
        }
    }

    func resetText() {
        text = ""
    }

    private func commit(letter: String, slotID: String, timestamp: TimeInterval) {
        text.append(letter)
        statusText = "Committed: \(letter)"
        lockedSlotID = slotID
        lastCommitTime = timestamp
        globalAnchor = globalCursor
        selected = .none
        commitVersion += 1
    }

    private func shouldReleaseLock(at point: Point, slots: [LetterSlot]) -> Bool {
        guard let lockedSlotID else { return false }
        guard let slot = slots.first(where: { $0.id == lockedSlotID }) else {
            return true
        }

        let dx = point.x - slot.position.x
        let dy = point.y - slot.position.y
        return sqrt((dx * dx) + (dy * dy)) > releaseDistanceThreshold
    }
}
