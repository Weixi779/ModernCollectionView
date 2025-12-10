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
        registerCells()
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
            self?.store.items.map { [$0] } ?? []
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
    func registerCells() {
        collectionView.register(SquareShapeCell.self)
        collectionView.register(CircleShapeCell.self)
        collectionView.register(TriangleShapeCell.self)
        collectionView.register(DiamondShapeCell.self)
    }

    func configureDataSource() {
        dataSource = ShapeDataSource(collectionView: collectionView) { [weak self] collectionView, indexPath, item in
            guard let self, let latest = store.item(for: item.id) else { return UICollectionViewCell() }

            switch latest.model {
            case .square(let contents):
                let cell: SquareShapeCell = collectionView.dequeueReusableCell(for: indexPath)
                cell.configure(contents: contents) { subIndex in
                    self.handleTap(itemID: latest.id, subIndex: subIndex)
                }
                return cell
            case .circle(let content):
                let cell: CircleShapeCell = collectionView.dequeueReusableCell(for: indexPath)
                cell.configure(content: content) {
                    self.handleTap(itemID: latest.id)
                }
                return cell
            case .triangle(let content):
                let cell: TriangleShapeCell = collectionView.dequeueReusableCell(for: indexPath)
                cell.configure(content: content) {
                    self.handleTap(itemID: latest.id)
                }
                return cell
            case .diamond(let content):
                let cell: DiamondShapeCell = collectionView.dequeueReusableCell(for: indexPath)
                cell.configure(content: content) {
                    self.handleTap(itemID: latest.id)
                }
                return cell
            }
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

    @objc
    func resetData() {
        store.reset(to: ShapeItem.orderedSeedData())
        applySnapshot()
    }
}

extension ShapeCollectionViewController: ShapeTapHandling {
    func handleTap(itemID: Int) {
        guard let updated = store.randomizeAppearance(of: itemID) else { return }
        var snapshot = dataSource.snapshot()
        snapshot.reconfigureItems([updated])
        dataSource.apply(snapshot, animatingDifferences: true)
    }

    func handleTap(itemID: Int, subIndex: Int) {
        handleTap(itemID: itemID)
    }
}

#Preview {
    ShapeCollectionViewController()
}
