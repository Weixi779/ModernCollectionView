import UIKit

/// Type-erased wrapper over any `ShapeRenderable`.
/// Mirrors Combine's AnyPublisher style: forward behaviors via closures, hide generics/associated types.
struct AnyShapeRenderable: ShapeConfigProviding {
    private let _id: () -> Int
    private let _kind: () -> ShapeKind
    private let _randomized: () -> AnyShapeRenderable
    private let _config: (ShapeTapHandling?) -> ShapeConfig
    private let _dequeue: (UICollectionView, IndexPath, ShapeViewState, ShapeTapHandling?) -> UICollectionViewCell

    init<R: ShapeRenderable>(_ base: R) {
        _id = { base.id }
        _kind = { base.kind }
        _randomized = { AnyShapeRenderable(base.randomized()) }
        _config = { tapDelegate in base.makeContentConfiguration(tapDelegate: tapDelegate) }
        _dequeue = { collectionView, indexPath, viewState, tapDelegate in
            base.dequeueCell(in: collectionView, indexPath: indexPath, viewState: viewState, tapDelegate: tapDelegate)
        }
    }

    var id: Int { _id() }
    var kind: ShapeKind { _kind() }

    func randomized() -> AnyShapeRenderable { _randomized() }

    func makeContentConfiguration(tapDelegate: ShapeTapHandling?) -> ShapeConfig {
        _config(tapDelegate)
    }

    func dequeueCell(in collectionView: UICollectionView,
                                 indexPath: IndexPath,
                                 viewState: ShapeViewState,
                                 tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        _dequeue(collectionView, indexPath, viewState, tapDelegate)
    }

}

extension AnyShapeRenderable: Hashable {
    static func == (lhs: AnyShapeRenderable, rhs: AnyShapeRenderable) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

// Convenience eraser for concrete types.
extension ShapeRenderable {
    func eraseToAny() -> AnyShapeRenderable { AnyShapeRenderable(self) }
}
