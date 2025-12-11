import UIKit
import SwiftUI

final class SquareShapeCell: UICollectionViewCell {
    private var renderItem: SquareRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(renderItem: SquareRenderItem, tapDelegate: ShapeTapHandling?) {
        self.renderItem = renderItem
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            WrapLayout(itemSpacing: 12, lineSpacing: 12) {
                ForEach(Array(renderItem.content.items.enumerated()), id: \.offset) { element in
                    SquareItemView(content: element.element) {
                        tapDelegate?.handleTap(itemID: renderItem.id, subIndex: element.offset)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
