import SwiftUI

struct TimeSelectionScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            VStack(spacing: FlowseedSpacing.spacingS) {
                Text("When works best\nfor you?")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)
                    .multilineTextAlignment(.center)

                Text("We'll send you a gentle reminder")
                    .font(FlowseedTypography.body())
                    .foregroundColor(.neutralGray700)
            }
            .padding(.top, FlowseedSpacing.spacing2XL)

            Spacer()

            VStack(spacing: FlowseedSpacing.spacingL) {
                Text("🕐")
                    .font(.system(size: 60))

                DatePicker(
                    "",
                    selection: $viewModel.preferredTime,
                    displayedComponents: .hourAndMinute
                )
                .datePickerStyle(.wheel)
                .labelsHidden()
                .frame(maxWidth: .infinity)
            }

            Spacer()

            FlowseedButton(title: "Continue", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}
