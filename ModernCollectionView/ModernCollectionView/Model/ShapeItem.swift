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
        switch shape {
        case .square:
            let items = (0..<Int.random(in: 1...4)).map { _ in
                SquareElement(size: CGFloat(Int.random(in: 80...150)), color: ShapeColor.random().value)
            }
            return ShapeItem(id: id, shape: shape, model: .square(content: SquareContent(items: items)))
        case .circle:
            let colors = (0..<2).map { _ in ShapeColor.random().value }
            let content = CircleContent(size: CGFloat(Int.random(in: 80...150)), colors: colors)
            return ShapeItem(id: id, shape: shape, model: .circle(content: content))
        case .triangle:
            let content = TriangleContent(
                size: CGFloat(Int.random(in: 80...150)),
                color: ShapeColor.random().value,
                rotation: Double.random(in: 0...180)
            )
            return ShapeItem(id: id, shape: shape, model: .triangle(content: content))
        case .diamond:
            let content = DiamondContent(
                size: CGFloat(Int.random(in: 80...150)),
                color: ShapeColor.random().value,
                orientation: DiamondOrientation.allCases.randomElement() ?? .vertical
            )
            return ShapeItem(id: id, shape: shape, model: .diamond(content: content))
        }
    }

    static func orderedSeedData() -> [ShapeItem] {
        (1...10).map { ShapeItem.random(id: $0) }
    }

    /// Returns a copy with randomized size and color (shape preserved).
    func withRandomizedAppearance() -> ShapeItem {
        var item = self
        switch item.model {
        case .square(var content):
            let mutatedItems = content.items.map { element in
                var element = element
                element.size = CGFloat(Int.random(in: 80...150))
                element.color = ShapeColor.random().value
                return element
            }
            content.items = mutatedItems
            item.model = .square(content: content)
        case .circle(var content):
            content.size = CGFloat(Int.random(in: 80...150))
            content.colors = content.colors.map { _ in ShapeColor.random().value }
            item.model = .circle(content: content)
        case .triangle(var content):
            content.size = CGFloat(Int.random(in: 80...150))
            content.color = ShapeColor.random().value
            content.rotation = Double.random(in: 0...180)
            item.model = .triangle(content: content)
        case .diamond(var content):
            content.size = CGFloat(Int.random(in: 80...150))
            content.color = ShapeColor.random().value
            content.orientation = DiamondOrientation.allCases.randomElement() ?? .vertical
            item.model = .diamond(content: content)
        }
        return item
    }
}

nonisolated extension ShapeItem: Hashable {
    static func == (lhs: ShapeItem, rhs: ShapeItem) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
