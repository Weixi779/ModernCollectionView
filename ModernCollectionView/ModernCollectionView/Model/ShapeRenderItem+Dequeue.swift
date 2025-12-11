import UIKit

extension ShapeRenderItem: ShapeConfigProviding {
    /// Type-erase the concrete render item for use in snapshots.
    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        switch self {
        case .square(let model):
            return model.dequeueCell(in: collectionView, indexPath: indexPath, tapDelegate: tapDelegate)
        case .circle(let model):
            return model.dequeueCell(in: collectionView, indexPath: indexPath, tapDelegate: tapDelegate)
        case .triangle(let model):
            return model.dequeueCell(in: collectionView, indexPath: indexPath, tapDelegate: tapDelegate)
        case .diamond(let model):
            return model.dequeueCell(in: collectionView, indexPath: indexPath, tapDelegate: tapDelegate)
        }
    }

    func makeContentConfiguration(tapDelegate: ShapeTapHandling?) -> ShapeConfig {
        switch self {
        case .square(let model):
            return model.makeContentConfiguration(tapDelegate: tapDelegate)
        case .circle(let model):
            return model.makeContentConfiguration(tapDelegate: tapDelegate)
        case .triangle(let model):
            return model.makeContentConfiguration(tapDelegate: tapDelegate)
        case .diamond(let model):
            return model.makeContentConfiguration(tapDelegate: tapDelegate)
        }
    }

    /// Erase concrete render items to a type-erased wrapper.
    func eraseToAny() -> AnyShapeRenderable {
        switch self {
        case .square(let model):
            return AnyShapeRenderable(model)
        case .circle(let model):
            return AnyShapeRenderable(model)
        case .triangle(let model):
            return AnyShapeRenderable(model)
        case .diamond(let model):
            return AnyShapeRenderable(model)
        }
    }
}
