import SwiftUI

struct ShapeItemsCellView: View {
    let shapeKind: ShapeKind
    let content: ShapeContent
    var onItemTap: (() -> Void)?

    var body: some View {
        view(for: shapeKind, content: content, onTap: { onItemTap?() })
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
    }

    @ViewBuilder
    private func view(for kind: ShapeKind, content: ShapeContent, onTap: @escaping () -> Void) -> some View {
        switch kind {
        case .square:
            SquareItemView(content: content, onTap: onTap)
        case .circle:
            CircleItemView(content: content, onTap: onTap)
        case .triangle:
            TriangleItemView(content: content, onTap: onTap)
        case .diamond:
            DiamondItemView(content: content, onTap: onTap)
        }
    }
}
