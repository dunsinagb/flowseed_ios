import SwiftUI

struct ColorSelectionScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            VStack(spacing: FlowseedSpacing.spacingS) {
                Text("Choose your seed's color")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)

                Text("This will be your companion's theme")
                    .font(FlowseedTypography.body())
                    .foregroundColor(.neutralGray700)
            }
            .padding(.top, FlowseedSpacing.spacing2XL)

            LazyVGrid(columns: columns, spacing: FlowseedSpacing.spacingS) {
                ForEach(SeedColor.allCases, id: \.self) { color in
                    ColorOption(
                        color: color,
                        isSelected: viewModel.selectedSeedColor == color
                    ) {
                        withAnimation(.spring(response: 0.3)) {
                            viewModel.selectedSeedColor = color
                        }
                    }
                }
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)

            Spacer()

            FlowseedButton(title: "Continue", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}

struct ColorOption: View {
    let color: SeedColor
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: FlowseedSpacing.spacingS) {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: color.gradientColors.map { Color(hex: $0) },
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 100)
                    .overlay(
                        Circle()
                            .stroke(isSelected ? Color.white : Color.clear, lineWidth: 4)
                    )
                    .overlay(
                        Circle()
                            .stroke(isSelected ? Color.flowseedPrimary : Color.clear, lineWidth: 2)
                    )

                Text(color.rawValue)
                    .font(FlowseedTypography.callout())
                    .foregroundColor(isSelected ? .neutralGray900 : .neutralGray600)
            }
            .padding(FlowseedSpacing.spacingS)
            .background(isSelected ? Color.white.opacity(0.5) : Color.clear)
            .cornerRadius(FlowseedRadius.large)
        }
        .flowseedShadow(isSelected ? .floating : .ambient)
    }
}
