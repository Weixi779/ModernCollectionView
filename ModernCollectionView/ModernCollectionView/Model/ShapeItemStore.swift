import UIKit

/// Maintains groups of consecutive shapes and provides helper APIs to mutate a snapshot.
typealias ShapeSnapshot = NSDiffableDataSourceSnapshot<ShapeSection, ShapeItem>
typealias ShapeDataSource = UICollectionViewDiffableDataSource<ShapeSection, ShapeItem>

final class ShapeItemStore {

    private(set) var items: [ShapeItem]
    private(set) var groups: [[ShapeItem]]

    init(initialItems: [ShapeItem]) {
        self.items = initialItems
        self.groups = ShapeItemStore.makeGroups(from: initialItems)
    }
    
    var itemCount: Int {
        items.count
    }

    func item(for id: Int) -> ShapeItem? {
        items.first(where: { $0.id == id })
    }

    func group(for id: Int) -> [ShapeItem]? {
        groups.first(where: { $0.first?.id == id })
    }

    func groupContent(for id: Int) -> (shape: ShapeKind, items: [(id: Int, content: ShapeContent)])? {
        guard let group = group(for: id), let shape = group.first?.shape else { return nil }
        let items = group.map { (id: $0.id, content: $0.content) }
        return (shape, items)
    }

    func reset(to newItems: [ShapeItem]) {
        items = newItems
        groups = Self.makeGroups(from: newItems)
    }

    func shuffle() {
        items.shuffle()
        groups = Self.makeGroups(from: items)
    }

    private func indices(for id: Int) -> (itemIndex: Int, groupIndex: Int)? {
        guard let itemIndex = items.firstIndex(where: { $0.id == id }) else { return nil }
        guard let groupIndex = groups.firstIndex(where: { group in group.contains(where: { $0.id == id }) }) else { return nil }
        return (itemIndex, groupIndex)
    }

    /// Randomize size and color for a given item id, keeping groups intact.
    /// Returns the ShapeItem representing that group in the snapshot.
    func randomizeAppearance(of id: Int) -> ShapeItem? {
        guard let (itemIndex, groupIndex) = indices(for: id) else { return nil }

        let mutated = items[itemIndex].withRandomizedAppearance()

        items[itemIndex] = mutated
        groups[groupIndex] = groups[groupIndex].map { $0.id == id ? mutated : $0 }

        return groups[groupIndex].first
    }

    /// Append a new item and update the provided snapshot in-place.
    /// If the new item matches the last group's shape, reconfigure that section item.
    /// Otherwise, append a new section and item.
    func append(_ item: ShapeItem, snapshot: inout ShapeSnapshot) {
        items.append(item)
        if var last = groups.last, let first = last.first, first.shape == item.shape {
            last.append(item)
            groups[groups.count - 1] = last
            snapshot.reconfigureItems([first])
        } else {
            groups.append([item])
            let section = ShapeSection(id: item.id)
            snapshot.appendSections([section])
            snapshot.appendItems([item], toSection: section)
        }
    }

    /// Build a fresh snapshot representing all current runs.
    func snapshot() -> ShapeSnapshot {
        var snapshot = ShapeSnapshot()
        for group in groups {
            guard let sectionItem = group.first else { continue }
            let section = ShapeSection(id: sectionItem.id)
            snapshot.appendSections([section])
            snapshot.appendItems([sectionItem], toSection: section)
        }
        return snapshot
    }

    private static func makeGroups(from items: [ShapeItem]) -> [[ShapeItem]] {
        return items.reduce(into: [[ShapeItem]]()) { result, item in
            if var last = result.last, let first = last.first, first.shape == item.shape {
                last.append(item)
                result[result.count - 1] = last
            } else {
                result.append([item])
            }
        }
    }
}
