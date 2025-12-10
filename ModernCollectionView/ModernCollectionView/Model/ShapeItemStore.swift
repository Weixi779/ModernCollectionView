import UIKit

/// Maintains groups of consecutive shapes and provides helper APIs to mutate a snapshot.
typealias ShapeSnapshot = NSDiffableDataSourceSnapshot<ShapeSection, ShapeItem>
typealias ShapeDataSource = UICollectionViewDiffableDataSource<ShapeSection, ShapeItem>

final class ShapeItemStore {

    private(set) var items: [ShapeItem]

    init(initialItems: [ShapeItem]) {
        self.items = initialItems
    }
    
    var itemCount: Int {
        items.count
    }

    func item(for id: Int) -> ShapeItem? {
        items.first(where: { $0.id == id })
    }

    func reset(to newItems: [ShapeItem]) {
        items = newItems
    }

    func shuffle() {
        items.shuffle()
    }

    private func indices(for id: Int) -> (itemIndex: Int, groupIndex: Int)? {
        guard let itemIndex = items.firstIndex(where: { $0.id == id }) else { return nil }
        return (itemIndex, itemIndex) // groupIndex mirrors itemIndex since one item per section
    }

    /// Randomize size and color for a given item id, keeping groups intact.
    /// Returns the ShapeItem representing that group in the snapshot.
    func randomizeAppearance(of id: Int) -> ShapeItem? {
        guard let (itemIndex, groupIndex) = indices(for: id) else { return nil }

        let mutated = items[itemIndex].withRandomizedAppearance()

        items[itemIndex] = mutated

        return items[groupIndex]
    }

    /// Append a new item and update the provided snapshot in-place.
    /// If the new item matches the last group's shape, reconfigure that section item.
    /// Otherwise, append a new section and item.
    func append(_ item: ShapeItem, snapshot: inout ShapeSnapshot) {
        items.append(item)
        let section = ShapeSection(id: item.id)
        snapshot.appendSections([section])
        snapshot.appendItems([item], toSection: section)
    }

    /// Build a fresh snapshot representing all current runs.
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
