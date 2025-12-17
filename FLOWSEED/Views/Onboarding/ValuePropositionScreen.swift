import SwiftUI

struct ValuePropositionScreen: View {
    var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            VStack(spacing: FlowseedSpacing.spacingL) {
                FeatureRow(icon: "timer", title: "Just 2-3 minutes", subtitle: "Tiny missions that fit any schedule")
                FeatureRow(icon: "sparkles", title: "Watch it grow", subtitle: "Your companion evolves with every action")
                FeatureRow(icon: "heart.fill", title: "Zero pressure", subtitle: "Gentle reminders, no guilt")
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)

            Spacer()

            FlowseedButton(title: "Let's Create Your Seed", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: FlowseedSpacing.spacingS) {
            Image(systemName: icon)
                .font(.system(size: 24, weight: .medium))
                .foregroundColor(.flowseedPrimary)
                .frame(width: 40, height: 40)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray900)

                Text(subtitle)
                    .font(FlowseedTypography.callout())
                    .foregroundColor(.neutralGray600)
            }

            Spacer()
        }
        .padding(FlowseedSpacing.spacingS)
        .background(Color.white.opacity(0.5))
        .cornerRadius(FlowseedRadius.large)
    }
}
