import SwiftUI
import UIKit

/// A rendering contract for shape content; typically a SwiftUI view, but can be hosted from UIKit as needed.
protocol ShapeContentRenderable {
    associatedtype Body: View
    init(content: ShapeContent)
    @ViewBuilder func render() -> Body
}
