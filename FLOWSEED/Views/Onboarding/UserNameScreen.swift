import SwiftUI

struct UserNameScreen: View {
    @Bindable var viewModel: OnboardingViewModel
    @FocusState private var isTextFieldFocused: Bool

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            Text("\(viewModel.selectedPersonality.emoji)")
                .font(.system(size: 80))

            if !viewModel.seedName.isEmpty {
                Text("\(viewModel.seedName) wants to\nknow your name")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)
                    .multilineTextAlignment(.center)
            } else {
                Text("What's your name?")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)
            }

            TextField("Your name", text: $viewModel.userName)
                .font(FlowseedTypography.body())
                .padding(FlowseedSpacing.spacingS)
                .background(Color.white.opacity(0.7))
                .cornerRadius(FlowseedRadius.large)
                .multilineTextAlignment(.center)
                .focused($isTextFieldFocused)
                .padding(.horizontal, FlowseedSpacing.spacingXL)

            Spacer()

            FlowseedButton(
                title: "Continue",
                style: .primary
            ) {
                viewModel.nextStep()
            }
            .disabled(!viewModel.canProceed(from: 7))
            .opacity(viewModel.canProceed(from: 7) ? 1.0 : 0.5)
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
