import Foundation

nonisolated enum ShapeKind: String, Hashable, CaseIterable, Sendable {
    case square
    case circle
    case triangle
    case diamond

    var systemImageName: String {
        switch self {
        case .square: return "square.fill"
        case .circle: return "circle.fill"
        case .triangle: return "triangle.fill"
        case .diamond: return "diamond.fill"
        }
    }
}

struct ShapeItem: Identifiable, Sendable {
    let id: Int
    var shape: ShapeKind
    var size: CGFloat
    var color: UInt32

    static func random(id: Int) -> ShapeItem {
        let shape = ShapeKind.allCases.randomElement() ?? .square
        let size = CGFloat(Int.random(in: 80...150))
        let color = ShapeColor.random().value
        return ShapeItem(id: id, shape: shape, size: size, color: color)
    }

    static func orderedSeedData() -> [ShapeItem] {
        (1...10).map { ShapeItem.random(id: $0) }
    }

    /// Returns a copy with randomized size and color (shape preserved).
    func withRandomizedAppearance() -> ShapeItem {
        var item = self
        item.size = CGFloat(Int.random(in: 80...150))
        item.color = ShapeColor.random().value
        return item
    }
}

nonisolated extension ShapeItem: Hashable {
    static func == (lhs: ShapeItem, rhs: ShapeItem) -> Bool {
        lhs.id == rhs.id &&
        lhs.shape == rhs.shape &&
        lhs.size == rhs.size &&
        lhs.color == rhs.color
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(shape)
        hasher.combine(size)
        hasher.combine(color)
    }
}
