import SwiftUI

struct NotificationPermissionScreen: View {
    @Bindable var viewModel: OnboardingViewModel
    @State private var isRequesting = false

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            Text("🔔")
                .font(.system(size: 80))

            Text("Stay connected with\n\(viewModel.seedName)")
                .font(FlowseedTypography.title1())
                .foregroundColor(.neutralGray900)
                .multilineTextAlignment(.center)

            Text("Get gentle daily reminders when your mission is ready")
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray700)
                .multilineTextAlignment(.center)
                .padding(.horizontal, FlowseedSpacing.spacingXL)

            Spacer()

            VStack(spacing: FlowseedSpacing.spacingS) {
                FlowseedButton(
                    title: isRequesting ? "Requesting..." : "Enable Notifications",
                    style: .primary
                ) {
                    Task {
                        isRequesting = true
                        _ = await NotificationManager.shared.requestAuthorization()
                        isRequesting = false
                        viewModel.nextStep()
                    }
                }
                .disabled(isRequesting)
                .padding(.horizontal, FlowseedSpacing.spacingL)

                FlowseedSmallButton(title: "Maybe Later") {
                    viewModel.nextStep()
                }
            }
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}
