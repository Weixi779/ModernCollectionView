import UIKit
import SwiftUI

final class ShapeCollectionViewController: UICollectionViewController {
    private let store = ShapeItemStore(initialItems: ShapeItem.orderedSeedData())
    @ViewLoading
    private var dataSource: ShapeDataSource

    init() {
        super.init(collectionViewLayout: ShapeCollectionViewController.makeCompositionalLayout(runsProvider: { [] }))
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("Use the programmatic initializer.")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Shape Layout"
        collectionView.backgroundColor = .systemGroupedBackground
        collectionView.setCollectionViewLayout(makeCompositionalLayout(), animated: false)
        configureNavigation()
        configureDataSource()
        applySnapshot(animating: false)
    }
}

// MARK: - Layout
private extension ShapeCollectionViewController {
    static func makeCompositionalLayout(runsProvider: @escaping () -> [[ShapeItem]]) -> UICollectionViewCompositionalLayout {
        UICollectionViewCompositionalLayout { sectionIndex, environment in
            let runs = runsProvider()
            guard sectionIndex < runs.count else { return nil }
            return sectionLayout(environment: environment)
        }
    }

    static func sectionLayout(environment: NSCollectionLayoutEnvironment) -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(400)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(400)
        )
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 8
        section.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12)
        section.orthogonalScrollingBehavior = .none
        return section
    }

    func makeCompositionalLayout() -> UICollectionViewLayout {
        ShapeCollectionViewController.makeCompositionalLayout { [weak self] in
            self?.store.groups ?? []
        }
    }
}

// MARK: - Navigation
private extension ShapeCollectionViewController {
    func configureNavigation() {
        let addAction = UIAction(title: "Add", image: UIImage(systemName: "plus")) { [weak self] _ in
            self?.insertItem()
        }
        let shuffleAction = UIAction(title: "Shuffle", image: UIImage(systemName: "shuffle")) { [weak self] _ in
            self?.shuffleItems()
        }
        let resetAction = UIAction(title: "Reset", image: UIImage(systemName: "arrow.counterclockwise")) { [weak self] _ in
            self?.resetData()
        }

        let menu = UIMenu(children: [addAction, shuffleAction, resetAction])
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: nil, image: UIImage(systemName: "ellipsis.circle"), primaryAction: nil, menu: menu)
    }
}

// MARK: - DataSource & Snapshot
private extension ShapeCollectionViewController {
    func configureDataSource() {
        let cellRegistration = UICollectionView.CellRegistration<UICollectionViewCell, ItemID> { [weak self] cell, _, itemID in
            guard let self, let group = store.group(for: itemID) else { return }
            cell.contentConfiguration = UIHostingConfiguration {
                ShapeItemsCellView(items: group, onItemTap: { [weak self] tapped in
                    self?.handleTap(on: tapped)
                })
            }
            cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
        }

        dataSource = ShapeDataSource(collectionView: collectionView) { collectionView, indexPath, itemID in
            collectionView.dequeueConfiguredReusableCell(using: cellRegistration, for: indexPath, item: itemID)
        }
    }

    func applySnapshot(animating: Bool = true) {
        let snapshot = store.snapshot()
        dataSource.apply(snapshot, animatingDifferences: animating)
    }
}

// MARK: - Actions
private extension ShapeCollectionViewController {
    func shuffleItems() {
        store.shuffle()
        applySnapshot()
    }

    func insertItem() {
        let newId = store.itemCount + 1
        let newItem = ShapeItem.random(id: newId)

        var snapshot = dataSource.snapshot()
        store.append(newItem, snapshot: &snapshot)
        dataSource.apply(snapshot, animatingDifferences: true)
    }

    func handleTap(on item: ShapeItem) {
        guard let headID = store.randomizeAppearance(of: item.id) else {
            print("handleTap: no headID for item \(item.id)")
            return
        }
        var snapshot = dataSource.snapshot()
        print("handleTap: item \(item.id) headID \(headID) before reload, items: \(snapshot.itemIdentifiers)")
        snapshot.reloadItems([headID])
        dataSource.apply(snapshot, animatingDifferences: true)
        print("handleTap: applied snapshot with reload for \(headID)")
    }

    @objc
    func resetData() {
        store.reset(to: ShapeItem.orderedSeedData())
        applySnapshot()
    }
}

#Preview {
    ShapeCollectionViewController()
}
