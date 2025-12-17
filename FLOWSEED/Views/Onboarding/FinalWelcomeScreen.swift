import SwiftUI

struct FinalWelcomeScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            MascotView(
                stage: .seedling,
                color: viewModel.selectedSeedColor,
                size: 120
            )

            if !viewModel.seedName.isEmpty {
                Text("Meet \(viewModel.seedName)!")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)
            }

            Text("Your journey begins now")
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray700)

            VStack(spacing: FlowseedSpacing.spacingXS) {
                Text("Remember:")
                    .font(FlowseedTypography.bodyMedium())
                    .foregroundColor(.neutralGray800)

                Text("Every tiny step counts 🌱")
                    .font(FlowseedTypography.callout())
                    .foregroundColor(.neutralGray600)
            }
            .padding(.top, FlowseedSpacing.spacingM)

            Spacer()

            FlowseedButton(title: "Start My First Mission", style: .primary) {
                viewModel.isComplete = true
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}
