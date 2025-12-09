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

    static func orderedSeedData() -> [ShapeItem] {
        [
            ShapeItem(id: 1, shape: .square, size: 80),
            ShapeItem(id: 2, shape: .square, size: 80),
            ShapeItem(id: 3, shape: .square, size: 80),
            ShapeItem(id: 4, shape: .circle, size: 72),
            ShapeItem(id: 5, shape: .circle, size: 72),
            ShapeItem(id: 6, shape: .triangle, size: 64),
            ShapeItem(id: 7, shape: .diamond, size: 72),
            ShapeItem(id: 8, shape: .diamond, size: 72),
            ShapeItem(id: 9, shape: .circle, size: 72),
            ShapeItem(id: 10, shape: .triangle, size: 64)
        ]
    }
}

nonisolated extension ShapeItem: Hashable {
    static func == (lhs: ShapeItem, rhs: ShapeItem) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
