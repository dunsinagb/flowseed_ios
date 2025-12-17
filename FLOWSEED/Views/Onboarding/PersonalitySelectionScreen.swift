import SwiftUI

struct PersonalitySelectionScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            VStack(spacing: FlowseedSpacing.spacingS) {
                Text("Choose a personality")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)

                Text("How should your seed behave?")
                    .font(FlowseedTypography.body())
                    .foregroundColor(.neutralGray700)
            }
            .padding(.top, FlowseedSpacing.spacing2XL)

            VStack(spacing: FlowseedSpacing.spacingS) {
                ForEach(SeedPersonality.allCases, id: \.self) { personality in
                    PersonalityOption(
                        personality: personality,
                        isSelected: viewModel.selectedPersonality == personality
                    ) {
                        withAnimation(.spring(response: 0.3)) {
                            viewModel.selectedPersonality = personality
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

struct PersonalityOption: View {
    let personality: SeedPersonality
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: FlowseedSpacing.spacingS) {
                Text(personality.emoji)
                    .font(.system(size: 32))

                VStack(alignment: .leading, spacing: 4) {
                    Text(personality.rawValue)
                        .font(FlowseedTypography.title3())
                        .foregroundColor(.neutralGray900)

                    Text(personality.description)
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
