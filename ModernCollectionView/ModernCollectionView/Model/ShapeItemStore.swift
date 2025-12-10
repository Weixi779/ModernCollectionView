import UIKit

/// Maintains runs of consecutive shapes and provides helper APIs to mutate a snapshot.
typealias SectionID = Int
typealias ShapeSnapshot = NSDiffableDataSourceSnapshot<SectionID, ShapeItem>
typealias ShapeDataSource = UICollectionViewDiffableDataSource<SectionID, ShapeItem>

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

    func group(for item: ShapeItem) -> [ShapeItem]? {
        groups.first(where: { $0.first?.id == item.id })
    }

    func reset(to newItems: [ShapeItem]) {
        items = newItems
        groups = Self.makeGroups(from: newItems)
    }

    func shuffle() {
        items.shuffle()
        groups = Self.makeGroups(from: items)
    }

    /// Randomize size and color for a given item, keeping run grouping intact,
    /// and update the provided snapshot to reconfigure the section head.
    func randomizeAppearance(of item: ShapeItem, snapshot: inout ShapeSnapshot) {
        guard let itemsIndex = items.firstIndex(of: item) else { return }
        guard let groupIndex = groups.firstIndex(where: { group in group.contains(item) }) else { return }
        let headBeforeMutation = groups[groupIndex].first

        let mutated = item.withRandomizedAppearance()

        items[itemsIndex] = mutated
        groups[groupIndex] = groups[groupIndex].map { $0 == item ? mutated : $0 }

        if let head = headBeforeMutation {
            snapshot.reconfigureItems([head])
        }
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
            snapshot.appendSections([item.id])
            snapshot.appendItems([item], toSection: item.id)
        }
    }

    /// Build a fresh snapshot representing all current runs.
    func snapshot() -> ShapeSnapshot {
        var snapshot = ShapeSnapshot()
        for group in groups {
            guard let sectionItem = group.first else { continue }
            snapshot.appendSections([sectionItem.id])
            snapshot.appendItems([sectionItem], toSection: sectionItem.id)
        }
        return snapshot
    }

    private static func makeGroups(from items: [ShapeItem]) -> [[ShapeItem]] {
        var result: [[ShapeItem]] = []
        var buffer: [ShapeItem] = []
        var currentShape: ShapeKind?

        func flush() {
            guard !buffer.isEmpty else { return }
            result.append(buffer)
            buffer.removeAll()
        }

        for item in items {
            if currentShape == nil {
                currentShape = item.shape
            }

            if item.shape == currentShape {
                buffer.append(item)
            } else {
                flush()
                currentShape = item.shape
                buffer.append(item)
            }
        }
        flush()
        return result
    }
}
