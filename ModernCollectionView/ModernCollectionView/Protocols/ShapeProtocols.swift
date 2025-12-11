import Foundation
import UIKit

/// Common identity for shape render items (can be used without associated types).
protocol ShapeIdentifiable: Hashable {
    var id: Int { get }
    var kind: ShapeKind { get }
}

/// Common behavior for content to randomize itself.
protocol ShapeContentRandomizable {
    static func random() -> Self
    func randomized() -> Self
}

/// Common behavior for render items to randomize themselves (with id).
protocol ShapeRenderRandomizable {
    static func random(id: Int) -> Self
    func randomized() -> Self
}

/// Shared behavior for rendering items to generate and mutate themselves.
protocol ShapeRenderable: ShapeIdentifiable, ShapeRenderRandomizable {
    associatedtype Content: ShapeContentRandomizable & Hashable
    var content: Content { get }
}

/// Common behavior for dequeuing cells for a render item.
protocol ShapeCellRegistering {
    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell
}
