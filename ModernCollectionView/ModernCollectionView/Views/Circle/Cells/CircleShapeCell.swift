import UIKit
import SwiftUI

final class CircleShapeCell: UICollectionViewCell {
    private var renderItem: CircleRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(renderItem: CircleRenderItem, tapDelegate: ShapeTapHandling?) {
        self.renderItem = renderItem
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            CircleItemView(content: renderItem) {
                tapDelegate?.handleTap(itemID: renderItem.id)
            }
            .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
