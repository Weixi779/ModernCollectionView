import SwiftUI

struct ShapeItemCellView: View {
    let item: ShapeItem
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(item.size, 120)
        Image(systemName: item.shape.systemImageName)
            .foregroundColor(Color(ShapeColor(value: item.color).uiColor))
            .font(.system(size: displaySize, weight: .bold))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}
