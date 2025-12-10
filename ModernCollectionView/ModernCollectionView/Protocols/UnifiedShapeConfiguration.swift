import UIKit
import SwiftUI

protocol UnifiedShapeConfiguration: UIContentConfiguration {}

extension UIHostingConfiguration: UnifiedShapeConfiguration where Content: View { }
