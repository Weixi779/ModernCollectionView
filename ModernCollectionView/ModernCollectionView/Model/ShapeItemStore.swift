import UIKit

/// Maintains render items and provides helper APIs to mutate a snapshot.
typealias ShapeSnapshot = NSDiffableDataSourceSnapshot<ShapeSection, AnyShapeRenderable>
typealias ShapeDataSource = UICollectionViewDiffableDataSource<ShapeSection, AnyShapeRenderable>

final class ShapeItemStore {

    private(set) var items: [AnyShapeRenderable]

    init(initialItems: [AnyShapeRenderable]) {
        self.items = initialItems
    }
    
    var itemCount: Int {
        items.count
    }

    func item(for id: Int) -> AnyShapeRenderable? {
        items.first(where: { $0.id == id })
    }

    func reset(to newItems: [AnyShapeRenderable]) {
        items = newItems
    }

    func shuffle() {
        items.shuffle()
    }

    private func index(for id: Int) -> Int? {
        items.firstIndex(where: { $0.id == id })
    }

    /// Randomize size and color for a given item id.
    /// Returns the Shape item representing that section in the snapshot.
    func randomizeAppearance(of id: Int) -> AnyShapeRenderable? {
        guard let idx = index(for: id) else { return nil }

        let mutated = items[idx].randomized()
        items[idx] = mutated
        return mutated
    }

    /// Append a new item and update the provided snapshot in-place.
    func append(_ item: AnyShapeRenderable, snapshot: inout ShapeSnapshot) {
        items.append(item)
        let section = ShapeSection(id: item.id)
        snapshot.appendSections([section])
        snapshot.appendItems([item], toSection: section)
    }

    /// Build a fresh snapshot representing all current items.
    func snapshot() -> ShapeSnapshot {
        var snapshot = ShapeSnapshot()
        for item in items {
            let section = ShapeSection(id: item.id)
            snapshot.appendSections([section])
            snapshot.appendItems([item], toSection: section)
        }
        return snapshot
    }
}
