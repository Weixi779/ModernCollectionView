import SwiftUI

struct ShapeItemsCellView: View {
    let items: [ShapeItem]
    var onItemTap: ((ShapeItem) -> Void)?

    var body: some View {
        WrapLayout(itemSpacing: 12, lineSpacing: 12) {
            ForEach(items) { item in
                ShapeItemCellView(item: item) {
                    onItemTap?(item)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}
