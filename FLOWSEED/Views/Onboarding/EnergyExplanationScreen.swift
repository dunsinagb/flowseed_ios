import SwiftUI

struct EnergyExplanationScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            Text("⚡️")
                .font(.system(size: 80))

            Text("Here's how it works")
                .font(FlowseedTypography.title1())
                .foregroundColor(.neutralGray900)

            VStack(alignment: .leading, spacing: FlowseedSpacing.spacingM) {
                StepRow(number: "1", text: "Pick hobbies you want to grow")
                StepRow(number: "2", text: "Get one tiny mission each day")
                StepRow(number: "3", text: "Complete it in 2-3 minutes")
                StepRow(number: "4", text: "Watch your seed grow!")
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)

            Spacer()

            FlowseedButton(title: "Got It!", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}

struct StepRow: View {
    let number: String
    let text: String

    var body: some View {
        HStack(spacing: FlowseedSpacing.spacingS) {
            Text(number)
                .font(FlowseedTypography.title2())
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Color.flowseedPrimary)
                .cornerRadius(FlowseedRadius.large)

            Text(text)
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray800)

            Spacer()
        }
    }
}
