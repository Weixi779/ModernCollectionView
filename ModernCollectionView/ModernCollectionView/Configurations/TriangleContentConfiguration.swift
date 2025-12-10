import UIKit
import SwiftUI

struct TriangleContentConfiguration: UIContentConfiguration {
    let itemID: Int
    let content: ShapeContent
    weak var tapDelegate: ShapeTapHandling?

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

    func updated(for state: UIConfigurationState) -> TriangleContentConfiguration {
        self
    }
}
