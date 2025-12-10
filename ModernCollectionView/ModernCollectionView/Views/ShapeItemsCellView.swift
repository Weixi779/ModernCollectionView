import SwiftUI

struct ShapeItemsCellView: View {
    let shapeKind: ShapeKind
    let items: [(id: Int, content: ShapeContent)]
    var onItemTap: ((Int) -> Void)?

    var body: some View {
        WrapLayout(itemSpacing: 12, lineSpacing: 12) {
            ForEach(items, id: \.id) { element in
                view(for: shapeKind, content: element.content) { onItemTap?(element.id) }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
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
