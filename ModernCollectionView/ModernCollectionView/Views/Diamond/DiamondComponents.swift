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
