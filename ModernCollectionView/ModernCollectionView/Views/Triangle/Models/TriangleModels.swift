import Foundation
import UIKit

struct TriangleContent: Hashable {
    var size: CGFloat
    var color: UInt32
    var rotation: Double // degrees

    static func random() -> TriangleContent {
        TriangleContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            rotation: Double.random(in: 0...180)
        )
    }

    func randomized() -> TriangleContent {
        TriangleContent(
            size: CGFloat(Int.random(in: 80...150)),
            color: ShapeColor.random().value,
            rotation: Double.random(in: 0...180)
        )
    }
}

struct TriangleRenderItem: ShapeRenderable {
    var content: TriangleContent
    var id: Int
    var kind: ShapeKind { .triangle }

    static func random(id: Int) -> Self { .init(content: .random(), id: id) }
    func randomized() -> Self { .init(content: content.randomized(), id: id) }
}
