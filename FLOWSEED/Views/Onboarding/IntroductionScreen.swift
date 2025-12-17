import SwiftUI

struct IntroductionScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            Text("🌱")
                .font(.system(size: 100))

            Text("Meet Sproutie")
                .font(FlowseedTypography.title1())
                .foregroundColor(.neutralGray900)

            Text("Your tiny companion who grows with you as you nurture your hobbies")
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray700)
                .multilineTextAlignment(.center)
                .padding(.horizontal, FlowseedSpacing.spacingXL)

            Spacer()

            FlowseedButton(title: "Continue", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}
