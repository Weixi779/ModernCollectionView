import SwiftUI

struct ShapeItemsCellView: View {
    let items: [ShapeItem]
    var onItemTap: (ShapeItem) -> Void = { _ in }

    var body: some View {
        WrapLayout(itemSpacing: 12, lineSpacing: 12) {
            ForEach(items, id: \.id) { item in
                ShapeItemCellView(item: item) {
                    onItemTap(item)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}
