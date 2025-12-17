import SwiftUI

struct SeedNamingScreen: View {
    @Bindable var viewModel: OnboardingViewModel
    @FocusState private var isTextFieldFocused: Bool

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            Text("🌱")
                .font(.system(size: 80))

            Text("What should we call\nyour seed?")
                .font(FlowseedTypography.title1())
                .foregroundColor(.neutralGray900)
                .multilineTextAlignment(.center)

            TextField("Enter a name", text: $viewModel.seedName)
                .font(FlowseedTypography.body())
                .padding(FlowseedSpacing.spacingS)
                .background(Color.white.opacity(0.7))
                .cornerRadius(FlowseedRadius.large)
                .multilineTextAlignment(.center)
                .focused($isTextFieldFocused)
                .padding(.horizontal, FlowseedSpacing.spacingXL)

            Text("You can always change this later")
                .font(FlowseedTypography.caption())
                .foregroundColor(.neutralGray600)

            Spacer()

            FlowseedButton(
                title: "Continue",
                style: .primary
            ) {
                viewModel.nextStep()
            }
            .disabled(!viewModel.canProceed(from: 6))
            .opacity(viewModel.canProceed(from: 6) ? 1.0 : 0.5)
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                isTextFieldFocused = true
            }
        }
    }
}
