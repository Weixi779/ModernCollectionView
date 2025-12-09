import SwiftUI

struct ShapeItemCellView: View {
    let item: ShapeItem

    var body: some View {
        Image(systemName: item.shape.systemImageName)
            .foregroundColor(Color(item.shape.uiColor))
            .font(.system(size: item.size, weight: .bold))
            .frame(width: item.size, height: item.size)
    }
}
