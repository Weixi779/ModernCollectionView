import SwiftUI

struct CircleItemView: View {
    let content: CircleRenderItem
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.content.size, 120)
        let colors = content.content.colors.map { Color(ShapeColor(value: $0).uiColor) }
        Circle()
            .fill(LinearGradient(
                colors: colors.isEmpty ? [Color.gray] : colors,
                startPoint: .top,
                endPoint: .bottom))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}
