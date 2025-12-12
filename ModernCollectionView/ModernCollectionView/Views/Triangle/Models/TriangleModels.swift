import Foundation
import UIKit
import SwiftUI

struct TriangleContent: Hashable, ShapeContentRandomizable {
    var size: CGFloat
    var color: UInt32
    var rotation: Double // degrees

    static func random() -> TriangleContent {
        TriangleContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            rotation: Double.random(in: 0...180)
        )
    }

    func randomized() -> TriangleContent {
        TriangleContent.random()
    }
}

struct TriangleRenderItem: ShapeRenderable {
    let id: Int
    var content: TriangleContent
    var kind: ShapeKind { .triangle }

    static func random(id: Int) -> Self { .init(id: id, content: TriangleContent.random()) }
    func randomized() -> Self { .init(id: id, content: content.randomized()) }

    func makeContentConfiguration(tapDelegate: ShapeTapHandling?) -> ShapeConfig {
        UIHostingConfiguration {
            TriangleItemView(content: self, onTap: {
                tapDelegate?.handleTap(itemID: id)
            })
                .padding(12)
        }
    }

    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     viewState: ShapeViewState,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        let cell: TriangleShapeCell = collectionView.dequeueReusableCell(for: indexPath)
        cell.contentConfiguration = makeContentConfiguration(tapDelegate: tapDelegate)
        cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
        return cell
    }
}
