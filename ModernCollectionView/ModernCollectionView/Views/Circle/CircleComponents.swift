import UIKit
import SwiftUI

struct CircleItemView: View {
    let content: ShapeContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        Circle()
            .fill(Color(ShapeColor(value: content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}

final class CircleShapeCell: UICollectionViewCell {
    func configure(content: ShapeContent, onTap: @escaping () -> Void) {
        contentConfiguration = UIHostingConfiguration {
            CircleItemView(content: content, onTap: onTap)
                .padding(12)
        }
        backgroundConfiguration = UIBackgroundConfiguration.clear()
    }
}
