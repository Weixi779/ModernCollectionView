import Foundation
import UIKit
import SwiftUI

struct SquareElement: Hashable {
    var size: CGFloat
    var color: UInt32
}

struct SquareContent: Hashable, ShapeContentRandomizable {
    var items: [SquareElement]

    static func random() -> SquareContent {
        let count = Int.random(in: 1...4)
        let items = (0..<count).map { _ in
            SquareElement(
                size: CGFloat(Int.random(in: 80...150)),
                color: ShapeColor.random().value
            )
        }
        return SquareContent(items: items)
    }

    func randomized() -> SquareContent {
        SquareContent.random()
    }
}

struct SquareRenderItem: ShapeRenderable {
    let id: Int
    var content: SquareContent
    var kind: ShapeKind { .square }

    static func random(id: Int) -> Self { .init(id: id, content: SquareContent.random()) }
    func randomized() -> Self { .init(id: id, content: content.randomized()) }

    func makeContentConfiguration(tapDelegate: ShapeTapHandling?) -> ShapeConfig {
        UIHostingConfiguration {
            WrapLayout(itemSpacing: 12, lineSpacing: 12) {
                ForEach(Array(content.items.enumerated()), id: \.offset) { element in
                    SquareItemView(content: element.element) {
                        tapDelegate?.handleTap(itemID: id, subIndex: element.offset)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
        }
    }

    func dequeueCell(in collectionView: UICollectionView,
                     indexPath: IndexPath,
                     viewState: ShapeViewState,
                     tapDelegate: ShapeTapHandling?) -> UICollectionViewCell {
        let cell: SquareShapeCell = collectionView.dequeueReusableCell(for: indexPath)
        cell.contentConfiguration = makeContentConfiguration(tapDelegate: tapDelegate)
        cell.backgroundConfiguration = UIBackgroundConfiguration.clear()
        return cell
    }
}
