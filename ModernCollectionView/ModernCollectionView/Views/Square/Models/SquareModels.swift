import Foundation
import UIKit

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

struct SquareRenderItem: ShapeRenderable {
    var content: SquareContent
    var id: Int
    var kind: ShapeKind { .square }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}
