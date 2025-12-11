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
    private var item: ShapeRenderItem?
    weak var tapDelegate: ShapeTapHandling?

    func configure(item: ShapeRenderItem, content: TriangleRenderItem, tapDelegate: ShapeTapHandling?) {
        self.item = item
        self.tapDelegate = tapDelegate
        contentConfiguration = UIHostingConfiguration {
            TriangleItemView(content: content, onTap: {
                tapDelegate?.handleTap(itemID: item.id)
            })
                .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
