import UIKit
import SwiftUI

final class DiamondShapeCell: UICollectionViewCell {
    private var renderItem: DiamondRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(renderItem: DiamondRenderItem, tapDelegate: ShapeTapHandling?) {
        self.renderItem = renderItem
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            DiamondItemView(content: renderItem, onTap: {
                tapDelegate?.handleTap(itemID: renderItem.id)
            })
                .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
