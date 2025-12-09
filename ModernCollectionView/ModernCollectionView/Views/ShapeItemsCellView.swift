import SwiftUI

struct ShapeItemsCellView: View {
    let items: [ShapeItem]

    var body: some View {
        if items.count <= 1, let item = items.first {
            ShapeItemCellView(item: item)
        } else {
            let columns = [
                GridItem(.adaptive(minimum: 80, maximum: 160), spacing: 6)
            ]
            LazyVGrid(columns: columns, alignment: .leading, spacing: 6) {
                ForEach(items, id: \.id) { item in
                    ShapeItemCard(item: item)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
    }
}

private struct ShapeItemCard: View {
    let item: ShapeItem

    var body: some View {
        VStack {
            Image(systemName: item.shape.systemImageName)
                .foregroundColor(Color(item.shape.uiColor))
                .font(.system(size: item.size, weight: .semibold))
                .frame(width: item.size, height: item.size)
        }
        .frame(minWidth: max(100, item.size + 24), minHeight: max(100, item.size + 24))
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
