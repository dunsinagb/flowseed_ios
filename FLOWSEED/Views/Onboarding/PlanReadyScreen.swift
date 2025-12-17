import SwiftUI

struct PlanReadyScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            Text("🎉")
                .font(.system(size: 80))

            Text("Your plan is ready!")
                .font(FlowseedTypography.title1())
                .foregroundColor(.neutralGray900)

            VStack(alignment: .leading, spacing: FlowseedSpacing.spacingS) {
                PlanDetailRow(icon: "calendar", text: "\(viewModel.selectedHobbies.count) hobbies selected")
                PlanDetailRow(icon: "clock", text: "Daily missions at \(formatTime(viewModel.preferredTime))")
                PlanDetailRow(icon: "leaf.fill", text: "\(viewModel.selectedEnergyLevel.rawValue) pace")
            }
            .padding(.horizontal, FlowseedSpacing.spacingXL)

            Spacer()

            FlowseedButton(title: "Let's Start Growing!", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct PlanDetailRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: FlowseedSpacing.spacingXS) {
            Image(systemName: icon)
                .foregroundColor(.flowseedPrimary)
                .font(.system(size: 16, weight: .medium))
                .frame(width: 24)

            Text(text)
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray800)
        }
    }
}
