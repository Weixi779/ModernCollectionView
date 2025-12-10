import UIKit
import SwiftUI

/// Provides a UIContentConfiguration for a given content model.
protocol ShapeContentConfigurationProviding {
    associatedtype Content
    func configuration(for content: Content) -> UIContentConfiguration
}

/// A convenience provider that wraps a SwiftUI view into a UIHostingConfiguration.
struct HostingContentConfigProvider<ViewType: View, ContentModel>: ShapeContentConfigurationProviding {
    let buildView: (ContentModel) -> ViewType

    func configuration(for content: ContentModel) -> UIContentConfiguration {
        UIHostingConfiguration {
            buildView(content)
        }
    }
}
