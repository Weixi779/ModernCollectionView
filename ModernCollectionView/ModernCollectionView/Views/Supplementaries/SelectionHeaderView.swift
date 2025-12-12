import SwiftUI

struct SelectionHeaderView: View {
    let sectionID: Int
    let isSelectionMode: Bool
    let isSelected: Bool
    let selectedCount: Int
    let totalCount: Int
    var onToggle: (Int) -> Void = { _ in }
    var onSelectAll: (Int) -> Void = { _ in }
    var onClear: (Int) -> Void = { _ in }

    var body: some View {
        HStack(spacing: 12) {
            Button(action: { onToggle(sectionID) }) {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 20, weight: .semibold))
                Text(isSelected ? "Selected" : "Not selected")
                    .font(.system(size: 15, weight: .semibold))
            }
            .buttonStyle(.plain)

            Spacer()

            if isSelectionMode {
                Text("\(selectedCount)/\(totalCount)")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.secondary)

                Button("All", action: { onSelectAll(sectionID) })
                    .buttonStyle(.borderless)
                    .font(.system(size: 14, weight: .semibold))
                Button("Clear", action: { onClear(sectionID) })
                    .buttonStyle(.borderless)
                    .font(.system(size: 14, weight: .semibold))
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
    }
}
