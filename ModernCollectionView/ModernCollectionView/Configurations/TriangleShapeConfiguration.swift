import UIKit
import SwiftUI

struct TriangleShapeConfiguration: UnifiedShapeConfiguration {
    let itemID: Int
    let content: ShapeContent
    weak var tapDelegate: ShapeTapHandling?

    init(item: ShapeItem, tapDelegate: ShapeTapHandling?) {
        self.tapDelegate = tapDelegate
        self.itemID = item.id
        if case .triangle(let content) = item.model {
            self.content = content
        } else {
            self.content = ShapeContent(size: 0, color: 0)
        }
    }

    func makeContentView() -> UIView & UIContentView {
        UIHostingConfiguration {
            TriangleItemView(content: content) {
                tapDelegate?.handleTap(itemID: itemID)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
        }
        .makeContentView()
    }

    func updated(for state: UIConfigurationState) -> TriangleShapeConfiguration { self }
}
