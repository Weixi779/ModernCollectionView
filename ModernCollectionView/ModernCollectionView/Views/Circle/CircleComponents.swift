import UIKit
import SwiftUI

struct CircleItemView: View {
    let content: CircleContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        let colors = content.colors.map { Color(ShapeColor(value: $0).uiColor) }
        Circle()
            .fill(LinearGradient(
                colors: colors.isEmpty ? [Color.gray] : colors,
                startPoint: .top,
                endPoint: .bottom))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}

final class CircleShapeCell: UICollectionViewCell {
    private var item: ShapeItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(item: ShapeItem, content: CircleContent, tapDelegate: ShapeTapHandling?) {
        self.item = item
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            CircleItemView(content: content) {
                tapDelegate?.handleTap(itemID: item.id)
            }
            .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
