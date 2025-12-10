import UIKit

/// Produces UIContentConfiguration for a given render item.
final class ShapeConfigurationFactory {
    weak var tapDelegate: ShapeTapHandling?

    func configuration(for item: ShapeItem) -> UIContentConfiguration {
        switch item.model {
        case .square:
            return SquareShapeConfiguration(item: item, tapDelegate: tapDelegate)
        case .circle:
            return CircleShapeConfiguration(item: item, tapDelegate: tapDelegate)
        case .triangle:
            return TriangleShapeConfiguration(item: item, tapDelegate: tapDelegate)
        case .diamond:
            return DiamondShapeConfiguration(item: item, tapDelegate: tapDelegate)
        }
    }
}
