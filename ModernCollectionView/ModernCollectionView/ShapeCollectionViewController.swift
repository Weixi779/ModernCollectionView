import UIKit
import SwiftUI

final class ShapeCollectionViewController: UICollectionViewController {
    private typealias SectionID = Int
    private typealias DataSource = UICollectionViewDiffableDataSource<SectionID, ShapeItem>
    private typealias Snapshot = NSDiffableDataSourceSnapshot<SectionID, ShapeItem>

    private var items: [ShapeItem] = ShapeItem.orderedSeedData()
    private var runs: [[ShapeItem]] = []
    private var dataSource: DataSource!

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
        configureDataSource()
        applySnapshot(animating: false)
    }
}

// MARK: - Layout & Runs
private extension ShapeCollectionViewController {
    static func makeCompositionalLayout(runsProvider: @escaping () -> [[ShapeItem]]) -> UICollectionViewLayout {
        UICollectionViewCompositionalLayout { sectionIndex, environment in
            let runs = runsProvider()
            guard sectionIndex < runs.count else { return nil }
            let run = runs[sectionIndex]

            if run.count <= 1 {
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                                      heightDimension: .absolute(90))
                let item = NSCollectionLayoutItem(layoutSize: itemSize)
                item.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16)

                let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                                       heightDimension: .estimated(100))
                let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

                let section = NSCollectionLayoutSection(group: group)
                section.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0)
                return section
            }

            // Grid layout for multiple items in the same run; wrap to new rows if width is constrained.
            let availableWidth = environment.container.effectiveContentSize.width
            let horizontalPadding: CGFloat = 16
            let horizontalSpacing: CGFloat = 12
            let minItemWidth: CGFloat = 150
            let usableWidth = max(0, availableWidth - (horizontalPadding * 2))
            let columns = max(1, Int(floor((usableWidth + horizontalSpacing) / (minItemWidth + horizontalSpacing))))
            let itemWidthFraction = 1.0 / CGFloat(columns)

            let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(itemWidthFraction),
                                                  heightDimension: .absolute(130))
            let item = NSCollectionLayoutItem(layoutSize: itemSize)
            item.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8)

            let groupHeight: CGFloat = 146
            let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                                   heightDimension: .absolute(groupHeight))
            let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitem: item, count: columns)
            group.interItemSpacing = .fixed(horizontalSpacing)

            let section = NSCollectionLayoutSection(group: group)
            section.interGroupSpacing = 0
            section.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: horizontalPadding, bottom: 8, trailing: horizontalPadding)
            section.orthogonalScrollingBehavior = .none
            return section
        }
    }

    func makeCompositionalLayout() -> UICollectionViewLayout {
        ShapeCollectionViewController.makeCompositionalLayout { [weak self] in
            self?.runs ?? []
        }
    }

    func computeRuns(from source: [ShapeItem]) -> [[ShapeItem]] {
        var result: [[ShapeItem]] = []
        var buffer: [ShapeItem] = []
        var currentShape: ShapeKind?

        func flush() {
            guard !buffer.isEmpty else { return }
            result.append(buffer)
            buffer.removeAll()
        }

        for item in source {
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

    func layoutStyle(for item: ShapeItem) -> LayoutStyle {
        for run in runs where run.contains(where: { $0.id == item.id }) {
            return run.count > 1 ? .horizontal : .single
        }
        return .single
    }
}

// MARK: - DataSource & Snapshot
private extension ShapeCollectionViewController {
    func configureDataSource() {
        let cellRegistration = UICollectionView.CellRegistration<UICollectionViewCell, ShapeItem> { [weak self] cell, _, item in
            guard let self else { return }
            let style = self.layoutStyle(for: item)
            cell.contentConfiguration = UIHostingConfiguration {
                CellView(item: item, style: style)
            }
            cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
        }

        dataSource = DataSource(collectionView: collectionView) { collectionView, indexPath, item in
            collectionView.dequeueConfiguredReusableCell(using: cellRegistration, for: indexPath, item: item)
        }
    }

    func applySnapshot(animating: Bool = true) {
        runs = computeRuns(from: items)
        var snapshot = Snapshot()
        for (index, run) in runs.enumerated() {
            snapshot.appendSections([index])
            snapshot.appendItems(run, toSection: index)
        }
        dataSource.apply(snapshot, animatingDifferences: animating)
        collectionView.collectionViewLayout.invalidateLayout()
    }
}

// MARK: - Actions
private extension ShapeCollectionViewController {
    func shuffleItems() {
        items.shuffle()
        applySnapshot()
    }

    func insertItem() {
        let shape = ShapeKind.allCases.randomElement() ?? .square
        let newID = (items.map { $0.id }.max() ?? 0) + 1
        let new = ShapeItem(id: newID,
                            shape: shape,
                            title: "\(shape.rawValue.capitalized) \(items.count + 1)",
                            subtitle: "Generated",
                            content: "Added for testing layout grouping.")
        items.insert(new, at: 0)
        applySnapshot()
    }

    @objc
    func resetData() {
        items = ShapeItem.orderedSeedData()
        applySnapshot()
    }
}

// MARK: - UI Helpers
private enum LayoutStyle {
    case single
    case horizontal
}

private struct CellView: View {
    let item: ShapeItem
    let style: LayoutStyle

    var body: some View {
        switch style {
        case .single:
            singleView
        case .horizontal:
            cardView
        }
    }

    private var singleView: some View {
        HStack(alignment: .top, spacing: 12) {
            shapeIcon
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title).font(.headline)
                Text(item.subtitle).font(.subheadline).foregroundStyle(.secondary)
                Text(item.content).font(.footnote).foregroundStyle(.secondary).lineLimit(2)
            }
            Spacer()
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 4)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var cardView: some View {
        VStack(alignment: .leading, spacing: 6) {
            shapeIcon
                .frame(height: 24)
            Text(item.title).font(.headline)
            Text(item.subtitle).font(.subheadline).foregroundStyle(.secondary)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var shapeIcon: some View {
        Image(systemName: item.shape.systemImageName)
            .foregroundColor(Color(item.shape.uiColor))
    }
}

#Preview {
    ShapeCollectionViewController()
}

private extension ShapeKind {
    var uiColor: UIColor {
        switch self {
        case .square: return .systemBlue
        case .circle: return .systemGreen
        case .triangle: return .systemOrange
        case .diamond: return .systemPink
        }
    }
}
