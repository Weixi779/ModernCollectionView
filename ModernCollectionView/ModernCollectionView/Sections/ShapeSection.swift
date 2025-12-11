import Foundation

/// Section identifier representing a consecutive group of the same shape.
struct ShapeSection: Sendable, Hashable {
    let id: Int

    init(id: Int) {
        self.id = id
    }
}
