import UIKit
import SwiftUI

struct CircleItemView: View {
    let content: ShapeContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        Circle()
            .fill(Color(ShapeColor(value: content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}

final class CircleShapeCell: UICollectionViewCell {
    private var item: ShapeItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(item: ShapeItem, content: ShapeContent, tapDelegate: ShapeTapHandling?) {
        self.item = item
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            CircleItemView(content: content, onTap: {
                tapDelegate?.handleTap(itemID: item.id)
            })
                .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
