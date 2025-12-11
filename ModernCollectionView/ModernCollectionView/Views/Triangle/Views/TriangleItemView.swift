import SwiftUI

struct TriangleItemView: View {
    let content: TriangleRenderItem
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.content.size, 120)
        TriangleShape()
            .fill(Color(ShapeColor(value: content.content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .rotationEffect(.degrees(content.content.rotation))
            .onTapGesture(perform: onTap)
    }
}

private struct TriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
