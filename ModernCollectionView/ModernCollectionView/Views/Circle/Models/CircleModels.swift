import Foundation
import UIKit

struct CircleContent: Hashable {
    var size: CGFloat
    var colors: [UInt32] // gradient stops

    static func random() -> CircleContent {
        let colors = (0..<2).map { _ in ShapeColor.random().value }
        return CircleContent(
            size: CGFloat(Int.random(in: 80...150)),
            colors: colors
        )
    }

    func randomized() -> CircleContent {
        CircleContent(
            size: CGFloat(Int.random(in: 80...150)),
            colors: colors.map { _ in ShapeColor.random().value }
        )
    }
}

struct CircleRenderItem: ShapeRenderable {
    var content: CircleContent
    var id: Int
    var kind: ShapeKind { .circle }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}
