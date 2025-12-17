import SwiftUI

struct FlowseedCard<Content: View>: View {
    let content: Content
    let gradient: LinearGradient?
    let padding: CGFloat

    init(
        gradient: LinearGradient? = nil,
        padding: CGFloat = FlowseedSpacing.spacingL,
        @ViewBuilder content: () -> Content
    ) {
        self.gradient = gradient
        self.padding = padding
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .background(
                Group {
                    if let gradient = gradient {
                        gradient
                    } else {
                        Color.white
                    }
                }
            )
            .cornerRadius(FlowseedRadius.xxl)
            .flowseedShadow(.floating)
    }
}

struct SelectableChip: View {
    let title: String
    let icon: String?
    let isSelected: Bool
    let action: () -> Void

    init(title: String, icon: String? = nil, isSelected: Bool, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.isSelected = isSelected
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: FlowseedSpacing.spacing2XS) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .medium))
                }
                Text(title)
                    .font(FlowseedTypography.callout())
            }
            .foregroundColor(isSelected ? .white : .neutralGray700)
            .padding(.horizontal, FlowseedSpacing.spacingS)
            .padding(.vertical, FlowseedSpacing.spacingXS)
            .background(isSelected ? Color.flowseedPrimary : Color.neutralGray100)
            .cornerRadius(FlowseedRadius.xxxl)
            .overlay(
                RoundedRectangle(cornerRadius: FlowseedRadius.xxxl)
                    .stroke(isSelected ? Color.flowseedPrimary : Color.clear, lineWidth: 2)
            )
        }
        .flowseedShadow(isSelected ? .ambient : .ambient)
    }
}
