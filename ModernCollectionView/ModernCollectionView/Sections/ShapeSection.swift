import Foundation

/// Section identifier representing a consecutive group of the same shape.
struct ShapeSection: Sendable {
    let id: Int

    init(id: Int) {
        self.id = id
    }
}

nonisolated extension ShapeSection: Hashable {
    static func == (lhs: ShapeSection, rhs: ShapeSection) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
