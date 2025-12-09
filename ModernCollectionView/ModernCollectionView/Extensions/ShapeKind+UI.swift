import UIKit

extension ShapeKind {
    var uiColor: UIColor {
        switch self {
        case .square: return .systemBlue
        case .circle: return .systemGreen
        case .triangle: return .systemOrange
        case .diamond: return .systemPink
        }
    }
}
