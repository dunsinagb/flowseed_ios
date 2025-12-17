import SwiftUI

struct SeedIntroScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            Text("First, let's create\nyour unique seed")
                .font(FlowseedTypography.title1())
                .foregroundColor(.neutralGray900)
                .multilineTextAlignment(.center)

            Text("Choose a color and personality\nthat feels right to you")
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray700)
                .multilineTextAlignment(.center)

            Text("🌱")
                .font(.system(size: 80))
                .padding(.top, FlowseedSpacing.spacingXL)

            Spacer()

            FlowseedButton(title: "Choose Color", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}
