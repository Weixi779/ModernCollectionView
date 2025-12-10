import SwiftUI

struct ShapeItemsCellView: View {
    let shapeKind: ShapeKind
    let items: [(id: Int, content: ShapeContent)]
    var onItemTap: ((Int) -> Void)?

    var body: some View {
        WrapLayout(itemSpacing: 12, lineSpacing: 12) {
            ForEach(items, id: \.id) { element in
                ShapeItemCellView(shapeKind: shapeKind, content: element.content) {
                    onItemTap?(element.id)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}
