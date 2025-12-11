import UIKit
import SwiftUI
import Foundation

// Square-specific SwiftUI view and layout helpers.
struct SquareItemView: View {
    let content: SquareElement
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(Color(ShapeColor(value: content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}

/// Simple wrapping layout for horizontally flowing items.
struct WrapLayout: Layout {
    var itemSpacing: CGFloat
    var lineSpacing: CGFloat

    init(itemSpacing: CGFloat = 8, lineSpacing: CGFloat = 8) {
        self.itemSpacing = itemSpacing
        self.lineSpacing = lineSpacing
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.replacingUnspecifiedDimensions().width
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var lineHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if currentX > 0 && currentX + size.width + itemSpacing > width {
                currentX = 0
                currentY += lineHeight + lineSpacing
                lineHeight = 0
            }
            currentX += size.width + (currentX > 0 ? itemSpacing : 0)
            lineHeight = max(lineHeight, size.height)
        }

        return CGSize(width: width, height: currentY + lineHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var currentX = bounds.minX
        var currentY = bounds.minY
        var lineHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if currentX > bounds.minX && currentX + size.width + itemSpacing > bounds.maxX {
                currentX = bounds.minX
                currentY += lineHeight + lineSpacing
                lineHeight = 0
            }

            subview.place(
                at: CGPoint(x: currentX, y: currentY),
                proposal: ProposedViewSize(width: size.width, height: size.height)
            )

            currentX += size.width + itemSpacing
            lineHeight = max(lineHeight, size.height)
        }
    }
}

/// Square cell dedicated to hosting wrapped square items.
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
