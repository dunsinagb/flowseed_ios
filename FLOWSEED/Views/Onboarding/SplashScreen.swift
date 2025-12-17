import SwiftUI

struct SplashScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            // Large mascot
            Text("🌱")
                .font(.system(size: 120))

            Text("Flowseed")
                .font(FlowseedTypography.largeTitle())
                .foregroundColor(.neutralGray900)

            Text("Grow your hobbies,\none tiny step at a time")
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray700)
                .multilineTextAlignment(.center)

            Spacer()

            FlowseedButton(title: "Begin", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}
