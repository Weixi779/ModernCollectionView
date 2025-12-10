import SwiftUI

struct SquareItemView: View {
    let content: ShapeContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(Color(ShapeColor(value: content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}

struct CircleItemView: View {
    let content: ShapeContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        Circle()
            .fill(Color(ShapeColor(value: content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}

struct TriangleItemView: View {
    let content: ShapeContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        TriangleShape()
            .fill(Color(ShapeColor(value: content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
            .onTapGesture(perform: onTap)
    }
}

struct DiamondItemView: View {
    let content: ShapeContent
    var onTap: () -> Void = {}

    var body: some View {
        let displaySize = min(content.size, 120)
        DiamondShape()
            .fill(Color(ShapeColor(value: content.color).uiColor))
            .frame(width: displaySize, height: displaySize)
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

private struct DiamondShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        path.closeSubpath()
        return path
    }
}
