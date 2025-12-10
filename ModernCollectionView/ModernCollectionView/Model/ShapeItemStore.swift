import UIKit

/// Maintains groups of consecutive shapes and provides helper APIs to mutate a snapshot.
typealias SectionID = Int
typealias ItemID = Int
typealias ShapeSnapshot = NSDiffableDataSourceSnapshot<SectionID, ItemID>
typealias ShapeDataSource = UICollectionViewDiffableDataSource<SectionID, ItemID>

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

    func item(for id: ItemID) -> ShapeItem? {
        items.first(where: { $0.id == id })
    }

    func group(for id: ItemID) -> [ShapeItem]? {
        groups.first(where: { $0.first?.id == id })
    }

    func reset(to newItems: [ShapeItem]) {
        items = newItems
        groups = Self.makeGroups(from: newItems)
    }

    func shuffle() {
        items.shuffle()
        groups = Self.makeGroups(from: items)
    }

    /// Randomize size and color for a given item id, keeping groups intact.
    /// Returns the updated group head id to allow callers to reconfigure that identifier.
    func randomizeAppearance(of id: ItemID) -> ItemID? {
        guard let itemsIndex = items.firstIndex(where: { $0.id == id }) else { return nil }
        guard let groupIndex = groups.firstIndex(where: { group in group.contains(where: { $0.id == id }) }) else { return nil }

        let mutated = items[itemsIndex].withRandomizedAppearance()

        items[itemsIndex] = mutated
        groups[groupIndex] = groups[groupIndex].map { $0.id == id ? mutated : $0 }

        let headID = groups[groupIndex].first?.id
        print("randomizeAppearance: mutated id \(id) -> size \(mutated.size), color \(mutated.color), headID \(headID ?? -1)")
        return headID
    }

    /// Append a new item and update the provided snapshot in-place.
    /// If the new item matches the last group's shape, reconfigure that section item.
    /// Otherwise, append a new section and item.
    func append(_ item: ShapeItem, snapshot: inout ShapeSnapshot) {
        items.append(item)
        if var last = groups.last, let first = last.first, first.shape == item.shape {
            last.append(item)
            groups[groups.count - 1] = last
            snapshot.reconfigureItems([first.id])
        } else {
            groups.append([item])
            snapshot.appendSections([item.id])
            snapshot.appendItems([item.id], toSection: item.id)
        }
    }

    /// Build a fresh snapshot representing all current runs.
    func snapshot() -> ShapeSnapshot {
        var snapshot = ShapeSnapshot()
        for group in groups {
            guard let sectionItem = group.first else { continue }
            snapshot.appendSections([sectionItem.id])
            snapshot.appendItems([sectionItem.id], toSection: sectionItem.id)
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
