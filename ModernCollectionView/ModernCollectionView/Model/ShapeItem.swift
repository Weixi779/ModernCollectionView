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
    var model: ShapeItemModel

    static func random(id: Int) -> ShapeItem {
        let shape = ShapeKind.allCases.randomElement() ?? .square
        return ShapeItem(id: id, shape: shape, model: ShapeItemModel.random(for: shape))
    }

    static func orderedSeedData() -> [ShapeItem] {
        (1...10).map { ShapeItem.random(id: $0) }
    }

    /// Returns a copy with randomized size and color (shape preserved).
    func withRandomizedAppearance() -> ShapeItem {
        var item = self
        item.model = item.model.randomized()
        return item
    }
}

nonisolated extension ShapeItem: Hashable {
    static func == (lhs: ShapeItem, rhs: ShapeItem) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
