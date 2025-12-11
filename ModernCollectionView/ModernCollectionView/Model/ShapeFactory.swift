import Foundation
import UIKit

enum ShapeFactory {
    /// Produce a random shape render item (type-erased) with the given id.
    static func random(id: Int) -> AnyShapeRenderable {
        let kind = ShapeKind.allCases.randomElement() ?? .square
        switch kind {
        case .square:
            return AnyShapeRenderable(SquareRenderItem.random(id: id))
        case .circle:
            return AnyShapeRenderable(CircleRenderItem.random(id: id))
        case .triangle:
            return AnyShapeRenderable(TriangleRenderItem.random(id: id))
        case .diamond:
            return AnyShapeRenderable(DiamondRenderItem.random(id: id))
        }
    }

    /// Produce an ordered seed list of render items.
    static func orderedSeedData(count: Int = 10) -> [AnyShapeRenderable] {
        (1...count).map { random(id: $0) }
    }
}
