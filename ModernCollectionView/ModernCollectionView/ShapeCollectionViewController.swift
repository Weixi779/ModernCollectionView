import UIKit
import SwiftUI

final class ShapeCollectionViewController: UICollectionViewController {
    private let store = ShapeItemStore(initialItems: ShapeFactory.orderedSeedData())
    @ViewLoading
    private var dataSource: ShapeDataSource
    private var viewState = ShapeViewState()
    private var selectedIDs = Set<Int>()

    init() {
        super.init(collectionViewLayout: ShapeCollectionViewController.makeCompositionalLayout(isSelectionMode: false))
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
    static func makeCompositionalLayout(isSelectionMode: Bool) -> UICollectionViewCompositionalLayout {
        UICollectionViewCompositionalLayout { _, environment in
            sectionLayout(environment: environment, isSelectionMode: isSelectionMode)
        }
    }

    static func sectionLayout(environment: NSCollectionLayoutEnvironment, isSelectionMode: Bool) -> NSCollectionLayoutSection {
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
        if isSelectionMode {
            let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                                    heightDimension: .absolute(44))
            let header = NSCollectionLayoutBoundarySupplementaryItem(
                layoutSize: headerSize,
                elementKind: UICollectionView.elementKindSectionHeader,
                alignment: .top)
            header.pinToVisibleBounds = true
            section.boundarySupplementaryItems = [header]
        } else {
            section.boundarySupplementaryItems = []
        }
        return section
    }

    func makeCompositionalLayout() -> UICollectionViewLayout {
        ShapeCollectionViewController.makeCompositionalLayout(isSelectionMode: viewState.isSelectionMode)
    }

    func updateLayoutForSelectionMode() {
        collectionView.setCollectionViewLayout(makeCompositionalLayout(), animated: false)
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
        let selectAction = UIAction(title: "Select", image: UIImage(systemName: "checkmark.circle")) { [weak self] _ in
            guard let self else { return }
            viewState.isSelectionMode.toggle()
            selectedIDs.removeAll()
            updateLayoutForSelectionMode()
            refreshAll(animating: false)
        }

        let menu = UIMenu(children: [addAction, shuffleAction, resetAction, selectAction])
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
        let headerRegistration = UICollectionView.SupplementaryRegistration<UICollectionViewCell>(elementKind: UICollectionView.elementKindSectionHeader) { [weak self] supplementaryView, elementKind, indexPath in
            guard let self else { return }
            let snapshot = dataSource.snapshot()
            guard indexPath.section < snapshot.sectionIdentifiers.count else { return }
            let section = snapshot.sectionIdentifiers[indexPath.section]
            let isSelected = self.selectedIDs.contains(section)
            supplementaryView.contentConfiguration = UIHostingConfiguration {
                SelectionHeaderView(
                    sectionID: section,
                    isSelectionMode: self.viewState.isSelectionMode,
                    isSelected: isSelected,
                    selectedCount: self.selectedIDs.count,
                    totalCount: self.store.itemCount,
                    onToggle: { [weak self] sectionID in
                        guard let self else { return }
                        self.updateSection(forID: sectionID)
                        self.refreshSection(forID: sectionID)
                    },
                    onSelectAll: { [weak self] sectionID in
                        guard let self else { return }
                        self.selectedIDs = Set(self.store.items.map { $0.id })
                        self.refreshAll(animating: false)
                    },
                    onClear: { [weak self] sectionID in
                        guard let self else { return }
                        self.selectedIDs.removeAll()
                        self.refreshAll(animating: false)
                    }
                )
            }
        }

        dataSource = ShapeDataSource(collectionView: collectionView) { [weak self] collectionView, indexPath, item in
            guard let self, let latest = store.item(for: item.id) else { return UICollectionViewCell() }
            let cell = latest.dequeueCell(in: collectionView,
                                          indexPath: indexPath,
                                          viewState: viewState,
                                          tapDelegate: self)
            cell.isSelected = selectedIDs.contains(item.id)
            return cell
        }

        dataSource.supplementaryViewProvider = { collectionView, kind, indexPath in
            guard self.viewState.isSelectionMode else { return nil }
            guard kind == UICollectionView.elementKindSectionHeader else { return nil }
            return collectionView.dequeueConfiguredReusableSupplementary(using: headerRegistration, for: indexPath)
        }
    }

    func applySnapshot(animating: Bool = true) {
        let snapshot = store.snapshot()
        dataSource.apply(snapshot, animatingDifferences: animating)
    }

    func refreshAll(animating: Bool = false) {
        var snapshot = dataSource.snapshot()
        let ids = snapshot.sectionIdentifiers
        snapshot.reloadSections(ids)
        dataSource.apply(snapshot, animatingDifferences: animating)
    }
    
    func refreshSection(forID id: Int, animating: Bool = false) {
        var snapshot = dataSource.snapshot()
        guard snapshot.sectionIdentifiers.contains(id) else { return }
        snapshot.reloadSections([id])
        dataSource.apply(snapshot, animatingDifferences: animating)
    }

    func toggleSelectionMode() {
        viewState.isSelectionMode.toggle()
        selectedIDs.removeAll()
        updateLayoutForSelectionMode()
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
        let newItem = ShapeFactory.random(id: newId)

        var snapshot = dataSource.snapshot()
        store.append(newItem, snapshot: &snapshot)
        dataSource.apply(snapshot, animatingDifferences: true)
    }

    @objc
    func resetData() {
        store.reset(to: ShapeFactory.orderedSeedData())
        applySnapshot()
    }
    
    func updateSection(forID id: Int) {
        if selectedIDs.contains(id) {
            selectedIDs.remove(id)
        } else {
            selectedIDs.insert(id)
        }
    }
}

extension ShapeCollectionViewController: ShapeTapHandling {
    func handleTap(itemID: Int) {
        if willClick(itemID: itemID) { return }
        guard let updated = store.randomizeAppearance(of: itemID) else { return }
        var snapshot = dataSource.snapshot()
        snapshot.reconfigureItems([updated])
        dataSource.apply(snapshot, animatingDifferences: true)
    }

    func handleTap(itemID: Int, subIndex: Int) {
        handleTap(itemID: itemID)
    }

    /// Pre-click interception: selection mode toggles selection and stops further handling.
    func willClick(itemID: Int) -> Bool {
        if viewState.isSelectionMode {
            updateSection(forID: itemID)
            refreshSection(forID: itemID)
            return true
        }
        return false
    }

    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let snapshot = dataSource.snapshot()
        let sections = snapshot.sectionIdentifiers
        guard indexPath.section < sections.count else { return }
        let sectionId = sections[indexPath.section]

        if viewState.isSelectionMode {
            updateSection(forID: sectionId)
            refreshSection(forID: sectionId)
            return
        }
    }
}

#Preview {
    ShapeCollectionViewController()
}
