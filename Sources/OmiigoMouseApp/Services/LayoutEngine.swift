import Foundation

struct LayoutEngine {
    let vowels = ["a", "e", "i", "o", "u"]
    let consonants = ["b", "c", "d", "f", "g", "h", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "v", "w", "x", "y", "z"]

    func makeSlots(
        anchor: Point,
        radius: Double = 182,
        consonantArcDegrees: Double = 94,
        vowelArcDegrees: Double = 34
    ) -> [LetterSlot] {
        let consonantHalfSpan = degreesToRadians(consonantArcDegrees / 2)
        let vowelHalfSpan = degreesToRadians(vowelArcDegrees / 2)

        let left = makeOrderedArc(
            letters: consonants,
            side: .left,
            anchor: anchor,
            radius: radius,
            angleStart: .pi - consonantHalfSpan,
            angleEnd: .pi + consonantHalfSpan
        )

        let right = makeOrderedArc(
            letters: vowels,
            side: .right,
            anchor: anchor,
            radius: radius,
            angleStart: vowelHalfSpan,
            angleEnd: -vowelHalfSpan
        )

        return left + right
    }

    private func makeOrderedArc(
        letters: [String],
        side: LetterSide,
        anchor: Point,
        radius: Double,
        angleStart: Double,
        angleEnd: Double
    ) -> [LetterSlot] {
        guard !letters.isEmpty else { return [] }

        let rawPoints = makeArcPoints(
            count: letters.count,
            anchor: anchor,
            radius: radius,
            angleStart: angleStart,
            angleEnd: angleEnd
        )

        let sortedPoints = rawPoints.sorted { lhs, rhs in
            lhs.y < rhs.y
        }

        return letters.enumerated().map { index, letter in
            let point = sortedPoints[index]
            return LetterSlot(
                id: "\(side.rawValue)-\(index)-\(letter)",
                letter: letter,
                side: side,
                order: index,
                position: point
            )
        }
    }

    private func makeArcPoints(
        count: Int,
        anchor: Point,
        radius: Double,
        angleStart: Double,
        angleEnd: Double
    ) -> [Point] {
        guard count > 0 else { return [] }
        let step = count == 1 ? 0 : (angleEnd - angleStart) / Double(count - 1)

        return (0..<count).map { index in
            let angle = angleStart + (Double(index) * step)
            let x = anchor.x + cos(angle) * radius
            let y = anchor.y + sin(angle) * radius
            return Point(x: x, y: y)
        }
    }

    private func degreesToRadians(_ degrees: Double) -> Double {
        degrees * .pi / 180
    }
}
