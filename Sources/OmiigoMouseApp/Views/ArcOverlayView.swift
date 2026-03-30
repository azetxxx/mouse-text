import SwiftUI

struct ArcOverlayView: View {
    let model: AppModel
    let windowOrigin: Point
    let overlaySize: CGSize

    private let chromePadding: Double = 16

    var body: some View {
        @Bindable var model = model

        return ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.black.opacity(0.78))
                .padding(chromePadding)

            ForEach(localSlots()) { slot in
                LetterBubbleView(
                    letter: slot.letter,
                    isSelected: isSelected(slot),
                    side: slot.side,
                    size: model.letterSize
                )
                .position(x: slot.position.x, y: slot.position.y)
            }

            CursorAnchorView()
                .position(anchorPoint())

            CursorPreviewView()
                .position(contentPoint(for: model.globalCursor))

            VStack(alignment: .leading, spacing: 8) {
                Text("omiigo-mouse")
                    .font(.system(size: 20, weight: .semibold))
                Text("English MVP · left consonants · right vowels")
                    .foregroundStyle(.secondary)
                Text(model.statusText)
                    .foregroundStyle(.secondary)
                Divider()
                ParameterControl(label: "Hit radius", value: $model.hitZoneRadius, range: 6...24, step: 1)
                ParameterControl(label: "Arc radius", value: $model.arcRadius, range: 90...240, step: 1)
                ParameterControl(label: "Letter size", value: $model.letterSize, range: 12...34, step: 1)
                ParameterControl(label: "Consonant arc°", value: $model.consonantArcDegrees, range: 20...180, step: 1)
                ParameterControl(label: "Vowel arc°", value: $model.vowelArcDegrees, range: 20...180, step: 1)
            }
            .padding(20)
            .frame(minWidth: 320, maxWidth: 320, maxHeight: .infinity, alignment: .topLeading)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

            VStack(alignment: .leading, spacing: 8) {
                Divider()
                Text("Text output")
                    .font(.system(size: 13, weight: .medium))
                Text(model.text.isEmpty ? "" : model.text)
                    .frame(maxWidth: .infinity, minHeight: 80, alignment: .topLeading)
                    .padding(12)
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(20)
            .frame(minWidth: 320, maxWidth: 320, maxHeight: .infinity, alignment: .bottomLeading)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
                .padding(chromePadding)
        }
        .frame(width: overlaySize.width, height: overlaySize.height)
    }

    private func isSelected(_ slot: LetterSlot) -> Bool {
        guard case let .letter(letter) = model.selected else { return false }
        return slot.letter == letter
    }

    private func anchorPoint() -> CGPoint {
        CGPoint(x: overlaySize.width / 2, y: overlaySize.height / 2)
    }

    private func localSlots() -> [LetterSlot] {
        let localAnchor = Point(x: overlaySize.width / 2, y: overlaySize.height / 2)
        return model.layoutEngine.makeSlots(
            anchor: localAnchor,
            radius: model.arcRadius,
            consonantArcDegrees: model.consonantArcDegrees,
            vowelArcDegrees: model.vowelArcDegrees
        )
    }

    private func contentPoint(for globalPoint: Point) -> CGPoint {
        CGPoint(
            x: globalPoint.x - windowOrigin.x,
            y: overlaySize.height - (globalPoint.y - windowOrigin.y)
        )
    }
}

private struct ParameterControl: View {
    let label: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    let step: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label)
                Spacer()
                Text("\(Int(value))")
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundStyle(.secondary)
            }
            Slider(value: $value, in: range, step: step)
                .frame(maxWidth: 260)
        }
    }
}

private struct LetterBubbleView: View {
    let letter: String
    let isSelected: Bool
    let side: LetterSide
    let size: Double

    var body: some View {
        Text(letter.uppercased())
            .font(.system(size: max(10, size * 0.54), weight: .bold, design: .rounded))
            .frame(width: size, height: size)
            .background(isSelected ? selectedColor : baseColor)
            .foregroundStyle(.white)
            .clipShape(Circle())
            .overlay(Circle().stroke(Color.white.opacity(0.12), lineWidth: 1))
            .shadow(color: .black.opacity(0.25), radius: 5, y: 2)
    }

    private var baseColor: Color {
        side == .left ? Color.blue.opacity(0.82) : Color.green.opacity(0.82)
    }

    private var selectedColor: Color {
        Color.orange.opacity(0.95)
    }
}

private struct CursorAnchorView: View {
    var body: some View {
        Circle()
            .stroke(Color.white.opacity(0.85), lineWidth: 2)
            .frame(width: 18, height: 18)
    }
}

private struct CursorPreviewView: View {
    var body: some View {
        Circle()
            .fill(Color.white.opacity(0.25))
            .frame(width: 10, height: 10)
    }
}
