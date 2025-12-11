import Foundation

/// Common identity for shape render items (can be used without associated types).
protocol ShapeIdentifiable: Hashable {
    var id: Int { get }
    var kind: ShapeKind { get }
}

/// Shared behavior for rendering items to generate and mutate themselves.
protocol ShapeRenderable: ShapeIdentifiable {
    associatedtype Content
    static func random(id: Int) -> Self
    func randomized() -> Self
    var content: Content { get }
}
