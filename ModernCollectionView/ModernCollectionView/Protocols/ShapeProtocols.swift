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

/// Provides typed content for a renderable.
protocol ShapeContentProviding {
    associatedtype Content: ShapeContentRandomizable & Hashable
    var content: Content { get }
}

/// Provides content configuration and cell dequeuing.
protocol ShapeConfigProviding {
    func makeContentConfiguration(tapDelegate: ShapeTapHandling?) -> ShapeConfig
    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     viewState: ShapeViewState,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell
}

/// Shared behavior for rendering items to generate and mutate themselves.
/// Composition of identity, randomization, content, and configuration.
protocol ShapeRenderable: ShapeIdentifiable, ShapeRenderRandomizable, ShapeContentProviding, ShapeConfigProviding {}
