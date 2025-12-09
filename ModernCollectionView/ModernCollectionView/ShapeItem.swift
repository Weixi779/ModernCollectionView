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
    var title: String
    var subtitle: String
    var content: String

    static func orderedSeedData() -> [ShapeItem] {
        [
            ShapeItem(id: 1, shape: .square, title: "Square A", subtitle: "Blue • 80pt", content: "Solid square with crisp edges."),
            ShapeItem(id: 2, shape: .square, title: "Square B", subtitle: "Blue • 80pt", content: "Second square to group with A."),
            ShapeItem(id: 3, shape: .square, title: "Square C", subtitle: "Blue • 80pt", content: "Third square for the same row."),
            ShapeItem(id: 4, shape: .circle, title: "Circle A", subtitle: "Green • 72pt", content: "First circle after squares."),
            ShapeItem(id: 5, shape: .circle, title: "Circle B", subtitle: "Green • 72pt", content: "Grouped with Circle A."),
            ShapeItem(id: 6, shape: .triangle, title: "Triangle", subtitle: "Orange • 64pt", content: "Single triangle sits alone."),
            ShapeItem(id: 7, shape: .diamond, title: "Diamond A", subtitle: "Pink • 72pt", content: "First diamond for grouping."),
            ShapeItem(id: 8, shape: .diamond, title: "Diamond B", subtitle: "Pink • 72pt", content: "Second diamond in the row."),
            ShapeItem(id: 9, shape: .circle, title: "Circle C", subtitle: "Green • 72pt", content: "A lone circle between other shapes."),
            ShapeItem(id: 10, shape: .triangle, title: "Triangle B", subtitle: "Orange • 64pt", content: "A second triangle starting a new row.")
        ]
    }
}

nonisolated extension ShapeItem: Hashable {
    static func == (lhs: ShapeItem, rhs: ShapeItem) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
