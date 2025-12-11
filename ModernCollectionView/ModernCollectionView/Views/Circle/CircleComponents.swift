import UIKit
import SwiftUI
import Foundation

struct CircleItemView: View {
    let content: CircleRenderItem
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.content.size, 120)
        let colors = content.content.colors.map { Color(ShapeColor(value: $0).uiColor) }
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
    private var item: ShapeRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(item: ShapeRenderItem, content: CircleRenderItem, tapDelegate: ShapeTapHandling?) {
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
