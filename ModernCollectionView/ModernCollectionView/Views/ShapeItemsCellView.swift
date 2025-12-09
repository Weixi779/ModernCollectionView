import SwiftUI

struct ShapeItemsCellView: View {
    let items: [ShapeItem]

    var body: some View {
        WrapLayout(itemSpacing: 12, lineSpacing: 12) {
            ForEach(items, id: \.id) { item in
                ShapeItemCard(item: item)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}

private struct ShapeItemCard: View {
    let item: ShapeItem

    var body: some View {
        let displaySize = min(item.size, 120)
        let cardSize = displaySize + 16
        VStack {
            Image(systemName: item.shape.systemImageName)
                .foregroundColor(Color(ShapeColor(value: item.color).uiColor))
                .font(.system(size: displaySize, weight: .semibold))
                .frame(width: displaySize, height: displaySize)
        }
        .frame(width: cardSize, height: cardSize)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
