import SwiftUI

struct ShapeItemCellView: View {
    let shapeKind: ShapeKind
    let content: ShapeContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        Image(systemName: shapeKind.systemImageName)
            .foregroundColor(Color(ShapeColor(value: content.color).uiColor))
            .font(.system(size: displaySize, weight: .bold))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}
