import UIKit
import SwiftUI

struct TriangleItemView: View {
    let content: TriangleRenderItem
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.content.size, 120)
        TriangleShape()
            .fill(Color(ShapeColor(value: content.content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .rotationEffect(.degrees(content.content.rotation))
            .onTapGesture(perform: onTap)
    }
}

private struct TriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

final class TriangleShapeCell: UICollectionViewCell {
    private var renderItem: TriangleRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(renderItem: TriangleRenderItem, tapDelegate: ShapeTapHandling?) {
        self.renderItem = renderItem
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            TriangleItemView(content: renderItem, onTap: {
                tapDelegate?.handleTap(itemID: renderItem.id)
            })
                .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
