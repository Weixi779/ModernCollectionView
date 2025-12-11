import Foundation
import UIKit

struct SquareElement: Hashable {
    var size: CGFloat
    var color: UInt32
}

struct SquareContent: Hashable, ShapeContentRandomizable {
    var items: [SquareElement]

    static func random() -> SquareContent {
        let count = Int.random(in: 1...4)
        let items = (0..<count).map { _ in
            SquareElement(
                size: CGFloat(Int.random(in: 80...150)),
                color: ShapeColor.random().value
            )
        }
        return SquareContent(items: items)
    }

    func randomized() -> SquareContent {
        SquareContent.random()
    }
}

struct SquareRenderItem: ShapeRenderable {
    let id: Int
    var content: SquareContent
    var kind: ShapeKind { .square }

    static func random(id: Int) -> Self { .init(id: id, content: SquareContent.random()) }
    func randomized() -> Self { .init(id: id, content: content.randomized()) }
}
