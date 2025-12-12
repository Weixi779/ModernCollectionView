import Foundation
import UIKit
import SwiftUI

struct CircleContent: Hashable, ShapeContentRandomizable {
    var size: CGFloat
    var colors: [UInt32] // gradient stops

    static func random() -> CircleContent {
        let colors = (0..<2).map { _ in ShapeColor.random().value }
        return CircleContent(
            size: CGFloat(Int.random(in: 80...150)),
            colors: colors
        )
    }

    func randomized() -> CircleContent {
        CircleContent.random()
    }
}

struct CircleRenderItem: ShapeRenderable {
    let id: Int
    var content: CircleContent
    var kind: ShapeKind { .circle }

    static func random(id: Int) -> Self { .init(id: id, content: CircleContent.random()) }
    func randomized() -> Self { .init(id: id, content: content.randomized()) }

    func makeContentConfiguration(tapDelegate: ShapeTapHandling?) -> ShapeConfig {
        UIHostingConfiguration {
            CircleItemView(content: self) {
                tapDelegate?.handleTap(itemID: id)
            }
            .padding(12)
        }
    }

    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     viewState: ShapeViewState,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        let cell: CircleShapeCell = collectionView.dequeueReusableCell(for: indexPath)
        cell.contentConfiguration = makeContentConfiguration(tapDelegate: tapDelegate)
        cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
        return cell
    }
}
