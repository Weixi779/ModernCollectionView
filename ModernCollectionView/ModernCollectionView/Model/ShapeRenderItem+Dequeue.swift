import UIKit

extension ShapeRenderItem: ShapeCellRegistering {
    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        switch self {
        case .square(let model):
            let cell: SquareShapeCell = collectionView.dequeueReusableCell(for: indexPath)
            cell.contentConfiguration = model.makeContentConfiguration(tapDelegate: tapDelegate)
            cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
            return cell
        case .circle(let model):
            let cell: CircleShapeCell = collectionView.dequeueReusableCell(for: indexPath)
            cell.contentConfiguration = model.makeContentConfiguration(tapDelegate: tapDelegate)
            cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
            return cell
        case .triangle(let model):
            let cell: TriangleShapeCell = collectionView.dequeueReusableCell(for: indexPath)
            cell.contentConfiguration = model.makeContentConfiguration(tapDelegate: tapDelegate)
            cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
            return cell
        case .diamond(let model):
            let cell: DiamondShapeCell = collectionView.dequeueReusableCell(for: indexPath)
            cell.contentConfiguration = model.makeContentConfiguration(tapDelegate: tapDelegate)
            cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
            return cell
        }
    }
}
