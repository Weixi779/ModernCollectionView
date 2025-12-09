import UIKit

struct ShapeColor: Hashable, Sendable {
    let value: UInt32

    var uiColor: UIColor {
        UIColor(hex: value)
    }

    static let square = ShapeColor(value: 0x0A84FF)   // systemBlue-ish
    static let circle = ShapeColor(value: 0x30D158)   // systemGreen-ish
    static let triangle = ShapeColor(value: 0xFF9500) // systemOrange-ish
    static let diamond = ShapeColor(value: 0xFF2D55)  // systemPink-ish

    static func random() -> ShapeColor {
        let palette: [ShapeColor] = [.square, .circle, .triangle, .diamond]
        return palette.randomElement() ?? .square
    }
}

private extension UIColor {
    convenience init(hex: UInt32) {
        let r = CGFloat((hex >> 16) & 0xFF) / 255.0
        let g = CGFloat((hex >> 8) & 0xFF) / 255.0
        let b = CGFloat(hex & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b, alpha: 1.0)
    }
}
