import UIKit

/// A cell that applies a provided UIContentConfiguration in updateConfiguration to avoid replacing content views.
class ShapeConfigurationCell: UICollectionViewCell {
    var shapeConfiguration: UIContentConfiguration? {
        didSet { setNeedsUpdateConfiguration() }
    }

    override func updateConfiguration(using state: UICellConfigurationState) {
        super.updateConfiguration(using: state)
        guard var configuration = shapeConfiguration else { return }
        configuration = configuration.updated(for: state)
        contentConfiguration = configuration
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}

// Distinct subclasses to provide unique reuse identifiers per shape kind.
final class SquareConfigurationCell: ShapeConfigurationCell {
}
final class CircleConfigurationCell: ShapeConfigurationCell {
}
final class TriangleConfigurationCell: ShapeConfigurationCell {
}
final class DiamondConfigurationCell: ShapeConfigurationCell {
}
