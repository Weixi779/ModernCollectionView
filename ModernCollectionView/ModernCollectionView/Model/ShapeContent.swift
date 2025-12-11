import Foundation

/// Common identity for shape render items (can be used without associated types).
protocol ShapeIdentifiable: Hashable {
    var id: Int { get }
    var kind: ShapeKind { get }
}

/// Shared behavior for rendering items to generate and mutate themselves.
protocol ShapeRenderable: ShapeIdentifiable {
    associatedtype Content
    static func random(id: Int) -> Self
    func randomized() -> Self
    var content: Content { get }
}

/// Rendering payloads for each shape kind.
struct SquareElement: Hashable {
    var size: CGFloat
    var color: UInt32
}

struct SquareContent: Hashable {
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

struct CircleContent: Hashable {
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

struct TriangleContent: Hashable {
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

struct DiamondContent: Hashable {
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

// Per-shape render items to hold the specific content type.
struct SquareRenderItem: ShapeRenderable {
    var content: SquareContent
    var id: Int
    var kind: ShapeKind { .square }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}

struct CircleRenderItem: ShapeRenderable {
    var content: CircleContent
    var id: Int
    var kind: ShapeKind { .circle }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}

struct TriangleRenderItem: ShapeRenderable {
    var content: TriangleContent
    var id: Int
    var kind: ShapeKind { .triangle }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}

struct DiamondRenderItem: ShapeRenderable {
    var content: DiamondContent
    var id: Int
    var kind: ShapeKind { .diamond }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}

/// Specialized render models per shape kind.
nonisolated enum ShapeRenderItem: Hashable {
    case square(SquareRenderItem)
    case circle(CircleRenderItem)
    case triangle(TriangleRenderItem)
    case diamond(DiamondRenderItem)

    var id: Int {
        switch self {
        case .square(let item): return item.id
        case .circle(let item): return item.id
        case .triangle(let item): return item.id
        case .diamond(let item): return item.id
        }
    }

    static func random(id: Int) -> ShapeRenderItem {
        let kind = ShapeKind.allCases.randomElement() ?? .square
        return random(for: kind, id: id)
    }

    static func random(for kind: ShapeKind, id: Int) -> ShapeRenderItem {
        switch kind {
        case .square:
            return .square(SquareRenderItem.random(id: id))
        case .circle:
            return .circle(CircleRenderItem.random(id: id))
        case .triangle:
            return .triangle(TriangleRenderItem.random(id: id))
        case .diamond:
            return .diamond(DiamondRenderItem.random(id: id))
        }
    }

    func randomized() -> ShapeRenderItem {
        switch self {
        case .square(let item):
            return .square(item.randomized())
        case .circle(let item):
            return .circle(item.randomized())
        case .triangle(let item):
            return .triangle(item.randomized())
        case .diamond(let item):
            return .diamond(item.randomized())
        }
    }
}

// Diffable identity: only id matters for equality/hash.
nonisolated extension ShapeRenderItem {
    static func == (lhs: ShapeRenderItem, rhs: ShapeRenderItem) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
