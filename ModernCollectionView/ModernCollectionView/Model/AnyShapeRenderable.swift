import UIKit

/// Type-erased wrapper over any `ShapeRenderable & ShapeCellRegistering`.
/// Mirrors Combine's AnyPublisher 思路：用闭包转发需要的行为，隐藏泛型/关联类型。
struct AnyShapeRenderable: Hashable, ShapeConfigProviding {
    private let _id: () -> Int
    private let _kind: () -> ShapeKind
    private let _randomized: () -> AnyShapeRenderable
    private let _config: (ShapeTapHandling?) -> ShapeConfig
    private let _dequeue: (UICollectionView, IndexPath, ShapeTapHandling?) -> UICollectionViewCell

    init<R: ShapeRenderable>(_ base: R) {
        _id = { base.id }
        _kind = { base.kind }
        _randomized = { AnyShapeRenderable(base.randomized()) }
        _config = { tapDelegate in base.makeContentConfiguration(tapDelegate: tapDelegate) }
        _dequeue = { collectionView, indexPath, tapDelegate in
            base.dequeueCell(in: collectionView, indexPath: indexPath, tapDelegate: tapDelegate)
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
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        _dequeue(collectionView, indexPath, tapDelegate)
    }

    // Diffable identity: only id.
    static func == (lhs: AnyShapeRenderable, rhs: AnyShapeRenderable) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

// Convenience eraser for concrete types.
extension ShapeRenderable {
    func eraseToAny() -> AnyShapeRenderable { AnyShapeRenderable(self) }
}
