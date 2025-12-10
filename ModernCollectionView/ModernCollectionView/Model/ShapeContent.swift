import Foundation

/// Rendering-only payload for a shape's appearance.
struct ShapeContent: Hashable {
    var size: CGFloat
    var color: UInt32
}

/// Specialized content models per shape kind.
enum ShapeItemModel: Hashable {
    case square(items: [ShapeContent])
    case circle(content: ShapeContent)
    case triangle(content: ShapeContent)
    case diamond(content: ShapeContent)
}
