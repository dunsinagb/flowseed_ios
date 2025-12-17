import SwiftUI

struct FlowseedButton: View {
    let title: String
    let style: ButtonStyle
    let action: () -> Void

    enum ButtonStyle {
        case primary
        case secondary
        case outline

        var backgroundColor: Color {
            switch self {
            case .primary:
                return .flowseedPrimary
            case .secondary:
                return .neutralGray100
            case .outline:
                return .clear
            }
        }

        var foregroundColor: Color {
            switch self {
            case .primary:
                return .white
            case .secondary:
                return .neutralGray800
            case .outline:
                return .flowseedPrimary
            }
        }

        var hasBorder: Bool {
            return self == .outline
        }
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(FlowseedTypography.bodyMedium())
                .foregroundColor(style.foregroundColor)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(style.backgroundColor)
                .cornerRadius(FlowseedRadius.xl)
                .overlay(
                    RoundedRectangle(cornerRadius: FlowseedRadius.xl)
                        .stroke(style.hasBorder ? Color.flowseedPrimary : Color.clear, lineWidth: 2)
                )
        }
        .flowseedShadow(.ambient)
    }
}

struct FlowseedSmallButton: View {
    let title: String
    let icon: String?
    let action: () -> Void

    init(title: String, icon: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: FlowseedSpacing.spacing2XS) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .medium))
                }
                Text(title)
                    .font(FlowseedTypography.callout())
            }
            .foregroundColor(.neutralGray600)
            .padding(.horizontal, FlowseedSpacing.spacingS)
            .padding(.vertical, FlowseedSpacing.spacing2XS)
            .background(Color.neutralGray100)
            .cornerRadius(FlowseedRadius.large)
        }
    }
}
