import UIKit

/// Produces UIContentConfiguration for a given render item.
final class ShapeConfigurationFactory {
    weak var tapDelegate: ShapeTapHandling?

    func configuration(for item: ShapeItem) -> UIContentConfiguration {
        switch item.model {
        case .square(let contents):
            return SquareContentConfiguration(itemID: item.id, contents: contents, tapDelegate: tapDelegate)
        case .circle(let content):
            return CircleContentConfiguration(itemID: item.id, content: content, tapDelegate: tapDelegate)
        case .triangle(let content):
            return TriangleContentConfiguration(itemID: item.id, content: content, tapDelegate: tapDelegate)
        case .diamond(let content):
            return DiamondContentConfiguration(itemID: item.id, content: content, tapDelegate: tapDelegate)
        }
    }
}
