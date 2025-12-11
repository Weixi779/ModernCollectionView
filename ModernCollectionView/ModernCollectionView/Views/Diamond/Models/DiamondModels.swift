import Foundation
import UIKit

enum DiamondOrientation: String, Hashable, CaseIterable {
    case vertical
    case horizontal
}

struct DiamondContent: Hashable {
    var size: CGFloat
    var color: UInt32
    var orientation: DiamondOrientation

    static func random() -> DiamondContent {
        DiamondContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            orientation: DiamondOrientation.allCases.randomElement() ?? .vertical
        )
    }

    func randomized() -> DiamondContent {
        DiamondContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            orientation: DiamondOrientation.allCases.randomElement() ?? .vertical
        )
    }
}

struct DiamondRenderItem: ShapeRenderable {
    var content: DiamondContent
    var id: Int
    var kind: ShapeKind { .diamond }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}
