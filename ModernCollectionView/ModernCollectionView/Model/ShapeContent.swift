import Foundation

/// Shared behavior for shape contents to generate and mutate themselves.
protocol ShapeContentRandomizable {
    static func random() -> Self
    func randomized() -> Self
}

/// Rendering payloads for each shape kind.
struct SquareElement: Hashable {
    var size: CGFloat
    var color: UInt32
}

struct SquareContent: Hashable, ShapeContentRandomizable {
    var items: [SquareElement]

    static func random() -> SquareContent {
        let count = Int.random(in: 1...4)
        let items = (0..<count).map { _ in
            SquareElement(
                size: CGFloat(Int.random(in: 80...150)),
                color: ShapeColor.random().value
            )
        }
        return SquareContent(items: items)
    }

    func randomized() -> SquareContent {
        var copy = self
        copy.items = items.map { element in
            var element = element
            element.size = CGFloat(Int.random(in: 80...150))
            element.color = ShapeColor.random().value
            return element
        }
        return copy
    }
}

struct CircleContent: Hashable, ShapeContentRandomizable {
    var size: CGFloat
    var colors: [UInt32] // gradient stops

    static func random() -> CircleContent {
        let colors = (0..<2).map { _ in ShapeColor.random().value }
        return CircleContent(
            size: CGFloat(Int.random(in: 80...150)),
            colors: colors
        )
    }

    func randomized() -> CircleContent {
        CircleContent(
            size: CGFloat(Int.random(in: 80...150)),
            colors: colors.map { _ in ShapeColor.random().value }
        )
    }
}

struct TriangleContent: Hashable, ShapeContentRandomizable {
    var size: CGFloat
    var color: UInt32
    var rotation: Double // degrees

    static func random() -> TriangleContent {
        TriangleContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            rotation: Double.random(in: 0...180)
        )
    }

    func randomized() -> TriangleContent {
        TriangleContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            rotation: Double.random(in: 0...180)
        )
    }
}

enum DiamondOrientation: String, Hashable, CaseIterable {
    case vertical
    case horizontal
}

struct DiamondContent: Hashable, ShapeContentRandomizable {
    var size: CGFloat
    var color: UInt32
    var orientation: DiamondOrientation

    static func random() -> DiamondContent {
        DiamondContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            orientation: DiamondOrientation.allCases.randomElement() ?? .vertical
        )
    }

    func randomized() -> DiamondContent {
        DiamondContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            orientation: DiamondOrientation.allCases.randomElement() ?? .vertical
        )
    }
}

/// Specialized content models per shape kind.
enum ShapeItemModel: Hashable {
    case square(content: SquareContent)
    case circle(content: CircleContent)
    case triangle(content: TriangleContent)
    case diamond(content: DiamondContent)

    static func random(for kind: ShapeKind) -> ShapeItemModel {
        switch kind {
        case .square:
            return .square(content: SquareContent.random())
        case .circle:
            return .circle(content: CircleContent.random())
        case .triangle:
            return .triangle(content: TriangleContent.random())
        case .diamond:
            return .diamond(content: DiamondContent.random())
        }
    }
}

extension ShapeItemModel: ShapeContentRandomizable {
    static func random() -> ShapeItemModel {
        let kind = ShapeKind.allCases.randomElement() ?? .square
        return random(for: kind)
    }

    func randomized() -> ShapeItemModel {
        switch self {
        case .square(let content):
            return .square(content: content.randomized())
        case .circle(let content):
            return .circle(content: content.randomized())
        case .triangle(let content):
            return .triangle(content: content.randomized())
        case .diamond(let content):
            return .diamond(content: content.randomized())
        }
    }
}
