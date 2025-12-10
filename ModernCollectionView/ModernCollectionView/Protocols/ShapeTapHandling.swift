import Foundation

/// Handles tap events from rendered shapes.
protocol ShapeTapHandling: AnyObject {
    func handleTap(itemID: Int)
    func handleTap(itemID: Int, subIndex: Int)
}
