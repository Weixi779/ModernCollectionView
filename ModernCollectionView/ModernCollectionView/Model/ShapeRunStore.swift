import UIKit

/// Maintains runs of consecutive shapes and provides helper APIs to mutate a snapshot.
typealias SectionID = Int
typealias ShapeSnapshot = NSDiffableDataSourceSnapshot<SectionID, ShapeItem>
typealias ShapeDataSource = UICollectionViewDiffableDataSource<SectionID, ShapeItem>

final class ShapeRunStore {

    private(set) var items: [ShapeItem]
    private(set) var runs: [[ShapeItem]]

    init(initialItems: [ShapeItem]) {
        self.items = initialItems
        self.runs = ShapeRunStore.groupedRuns(from: initialItems)
    }

    func run(for item: ShapeItem) -> [ShapeItem]? {
        runs.first(where: { $0.first?.id == item.id })
    }

    func reset(to newItems: [ShapeItem]) {
        items = newItems
        runs = ShapeRunStore.groupedRuns(from: newItems)
    }

    func shuffle() {
        items.shuffle()
        runs = ShapeRunStore.groupedRuns(from: items)
    }

    /// Append a new item and update the provided snapshot in-place.
    /// If the new item matches the last run's shape, reconfigure that section item.
    /// Otherwise, append a new section and item.
    func append(_ item: ShapeItem, snapshot: inout ShapeSnapshot) {
        items.append(item)
        if var last = runs.last, let first = last.first, first.shape == item.shape {
            last.append(item)
            runs[runs.count - 1] = last
            snapshot.reconfigureItems([first])
        } else {
            runs.append([item])
            snapshot.appendSections([item.id])
            snapshot.appendItems([item], toSection: item.id)
        }
    }

    /// Build a fresh snapshot representing all current runs.
    func snapshot() -> ShapeSnapshot {
        var snapshot = ShapeSnapshot()
        for run in runs {
            guard let sectionItem = run.first else { continue }
            snapshot.appendSections([sectionItem.id])
            snapshot.appendItems([sectionItem], toSection: sectionItem.id)
        }
        return snapshot
    }

    private static func groupedRuns(from items: [ShapeItem]) -> [[ShapeItem]] {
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
