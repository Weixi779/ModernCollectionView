import Foundation

/// Rendering payloads for each shape kind.
struct SquareElement: Hashable {
    var size: CGFloat
    var color: UInt32
}

struct SquareContent: Hashable {
    var items: [SquareElement]
}

struct CircleContent: Hashable {
    var size: CGFloat
    var colors: [UInt32] // gradient stops
}

struct TriangleContent: Hashable {
    var size: CGFloat
    var color: UInt32
    var rotation: Double // degrees
}

enum DiamondOrientation: String, Hashable, CaseIterable {
    case vertical
    case horizontal
}

struct DiamondContent: Hashable {
    var size: CGFloat
    var color: UInt32
    var orientation: DiamondOrientation
}

/// Specialized content models per shape kind.
enum ShapeItemModel: Hashable {
    case square(content: SquareContent)
    case circle(content: CircleContent)
    case triangle(content: TriangleContent)
    case diamond(content: DiamondContent)
}
