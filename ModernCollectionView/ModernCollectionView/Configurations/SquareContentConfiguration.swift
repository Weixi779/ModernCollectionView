import UIKit
import SwiftUI

struct SquareContentConfiguration: UIContentConfiguration {
    let itemID: Int
    let contents: [ShapeContent]
    weak var tapDelegate: ShapeTapHandling?

    func makeContentView() -> UIView & UIContentView {
        UIHostingConfiguration {
            WrapLayout(itemSpacing: 12, lineSpacing: 12) {
                ForEach(Array(contents.enumerated()), id: \.offset) { element in
                    SquareItemView(content: element.element) {
                        tapDelegate?.handleTap(itemID: itemID, subIndex: element.offset)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
        }
        .makeContentView()
    }

    func updated(for state: UIConfigurationState) -> SquareContentConfiguration {
        self
    }
}
