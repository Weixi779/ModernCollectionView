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

// Helper for seed data.
extension ShapeRenderItem {
    static func orderedSeedData() -> [ShapeRenderItem] {
        (1...10).map { ShapeRenderItem.random(id: $0) }
    }
}
