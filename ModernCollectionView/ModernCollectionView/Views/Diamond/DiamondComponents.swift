import UIKit
import SwiftUI

struct DiamondItemView: View {
    let content: DiamondRenderItem
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.content.size, 120)
        let rotation: Angle = content.content.orientation == .horizontal ? .degrees(45) : .degrees(0)
        DiamondShape()
            .fill(Color(ShapeColor(value: content.content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .rotationEffect(rotation)
            .onTapGesture(perform: onTap)
    }
}

private struct DiamondShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        path.closeSubpath()
        return path
    }
}

final class DiamondShapeCell: UICollectionViewCell {
    private var item: ShapeRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(item: ShapeRenderItem, content: DiamondRenderItem, tapDelegate: ShapeTapHandling?) {
        self.item = item
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            DiamondItemView(content: content, onTap: {
                tapDelegate?.handleTap(itemID: item.id)
            })
                .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
