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
