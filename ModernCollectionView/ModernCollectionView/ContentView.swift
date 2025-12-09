import SwiftUI
import UIKit

struct ContentView: View {
    var body: some View {
        ShapeContainer()
            .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}

private struct ShapeContainer: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let controller = ShapeCollectionViewController()
        return UINavigationController(rootViewController: controller)
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}
