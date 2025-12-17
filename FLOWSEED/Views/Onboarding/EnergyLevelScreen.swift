import SwiftUI

struct EnergyLevelScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            VStack(spacing: FlowseedSpacing.spacingS) {
                Text("What's your typical\nenergy level?")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)
                    .multilineTextAlignment(.center)

                Text("This helps us tailor your missions")
                    .font(FlowseedTypography.body())
                    .foregroundColor(.neutralGray700)
            }
            .padding(.top, FlowseedSpacing.spacing2XL)

            VStack(spacing: FlowseedSpacing.spacingS) {
                ForEach(EnergyLevel.allCases, id: \.self) { level in
                    EnergyLevelOption(
                        level: level,
                        isSelected: viewModel.selectedEnergyLevel == level
                    ) {
                        withAnimation(.spring(response: 0.3)) {
                            viewModel.selectedEnergyLevel = level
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

struct EnergyLevelOption: View {
    let level: EnergyLevel
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: FlowseedSpacing.spacingS) {
                Text(level.emoji)
                    .font(.system(size: 32))

                VStack(alignment: .leading, spacing: 4) {
                    Text(level.rawValue)
                        .font(FlowseedTypography.title3())
                        .foregroundColor(.neutralGray900)

                    Text(level.description)
                        .font(FlowseedTypography.callout())
                        .foregroundColor(.neutralGray600)
                }

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.flowseedPrimary)
                        .font(.system(size: 24))
                }
            }
            .padding(FlowseedSpacing.spacingS)
            .background(isSelected ? Color.white.opacity(0.7) : Color.white.opacity(0.3))
            .cornerRadius(FlowseedRadius.large)
        }
        .flowseedShadow(isSelected ? .floating : .ambient)
    }
}
