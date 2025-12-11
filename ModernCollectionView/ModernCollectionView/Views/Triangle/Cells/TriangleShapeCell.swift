import UIKit
import SwiftUI

final class TriangleShapeCell: UICollectionViewCell {
    private var renderItem: TriangleRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(renderItem: TriangleRenderItem, tapDelegate: ShapeTapHandling?) {
        self.renderItem = renderItem
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            TriangleItemView(content: renderItem, onTap: {
                tapDelegate?.handleTap(itemID: renderItem.id)
            })
                .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
