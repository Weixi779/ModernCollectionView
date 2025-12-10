import Foundation

/// Rendering-only payload for a shape's appearance.
struct ShapeContent: Hashable {
    var size: CGFloat
    var color: UInt32
}
