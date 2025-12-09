import UIKit
import SwiftUI

final class ShapeCollectionViewController: UICollectionViewController {
    private let store = ShapeRunStore(initialItems: ShapeItem.orderedSeedData())
    private var dataSource: ShapeDataSource!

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

// MARK: - Layout & Runs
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

    static func makeCompositionalLayout(runsProvider: @escaping () -> [[ShapeItem]]) -> UICollectionViewCompositionalLayout {
        UICollectionViewCompositionalLayout { sectionIndex, environment in
            let runs = runsProvider()
            guard sectionIndex < runs.count else { return nil }
            return sectionLayout()
        }
    }

    static func sectionLayout() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(180)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = .zero

        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(200)
        )
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 8
        section.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0)
        return section
    }

    func makeCompositionalLayout() -> UICollectionViewLayout {
        ShapeCollectionViewController.makeCompositionalLayout { [weak self] in
            self?.store.runs ?? []
        }
    }
}

// MARK: - DataSource & Snapshot
private extension ShapeCollectionViewController {
    func configureDataSource() {
        let cellRegistration = UICollectionView.CellRegistration<UICollectionViewCell, ItemID> { [weak self] cell, _, itemID in
            guard let self, let run = store.run(for: itemID) else { return }
            cell.contentConfiguration = UIHostingConfiguration {
                ShapeItemsCellView(items: run)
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
        let shape = ShapeKind.allCases.randomElement() ?? .square
        let newID = (store.items.map { $0.id }.max() ?? 0) + 1
        let newItem = ShapeItem(id: newID, shape: shape, size: 80)

        var snapshot = dataSource.snapshot()
        store.append(newItem, snapshot: &snapshot)
        dataSource.apply(snapshot, animatingDifferences: true)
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
