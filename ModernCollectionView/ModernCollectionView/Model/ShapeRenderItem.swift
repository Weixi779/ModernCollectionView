import Foundation

nonisolated enum ShapeKind: String, Hashable, CaseIterable, Sendable {
    case square
    case circle
    case triangle
    case diamond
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

    var kind: ShapeKind {
        switch self {
        case .square: return .square
        case .circle: return .circle
        case .triangle: return .triangle
        case .diamond: return .diamond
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

extension ShapeRenderItem {
    static func orderedSeedData() -> [ShapeRenderItem] {
        (1...10).map { ShapeRenderItem.random(id: $0) }
    }
}
