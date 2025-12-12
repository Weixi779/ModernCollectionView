import Foundation
import UIKit
import SwiftUI

enum DiamondOrientation: String, Hashable, CaseIterable {
    case vertical
    case horizontal
}

struct DiamondContent: Hashable, ShapeContentRandomizable {
    var size: CGFloat
    var color: UInt32
    var orientation: DiamondOrientation

    static func random() -> DiamondContent {
        DiamondContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            orientation: DiamondOrientation.allCases.randomElement() ?? .vertical
        )
    }

    func randomized() -> DiamondContent {
        DiamondContent.random()
    }
}

struct DiamondRenderItem: ShapeRenderable {
    let id: Int
    var content: DiamondContent
    var kind: ShapeKind { .diamond }

    static func random(id: Int) -> Self { .init(id: id, content: DiamondContent.random()) }
    func randomized() -> Self { .init(id: id, content: content.randomized()) }

    func makeContentConfiguration(tapDelegate: ShapeTapHandling?) -> ShapeConfig {
        UIHostingConfiguration {
            DiamondItemView(content: self, onTap: {
                tapDelegate?.handleTap(itemID: id)
            })
                .padding(12)
        }
    }

    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     viewState: ShapeViewState,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        let cell: DiamondShapeCell = collectionView.dequeueReusableCell(for: indexPath)
        cell.contentConfiguration = makeContentConfiguration(tapDelegate: tapDelegate)
        cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
        return cell
    }
}
