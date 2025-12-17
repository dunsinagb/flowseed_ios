import SwiftUI

struct GoalsScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            if !viewModel.userName.isEmpty {
                Text("Great to meet you,\n\(viewModel.userName)! 👋")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)
                    .multilineTextAlignment(.center)
            } else {
                Text("Let's get to know you 👋")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)
            }

            Text("What do you want to grow?")
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray700)
                .multilineTextAlignment(.center)
                .padding(.horizontal, FlowseedSpacing.spacingXL)

            VStack(alignment: .leading, spacing: FlowseedSpacing.spacingS) {
                GoalBullet(text: "Return to forgotten hobbies")
                GoalBullet(text: "Build tiny, consistent habits")
                GoalBullet(text: "Feel proud of small steps")
                GoalBullet(text: "Discover joy in micro-actions")
            }
            .padding(.horizontal, FlowseedSpacing.spacingXL)

            Spacer()

            FlowseedButton(title: "That's Me!", style: .primary) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)
        }
        .padding(.bottom, FlowseedSpacing.spacingXL)
    }
}

struct GoalBullet: View {
    let text: String

    var body: some View {
        HStack(spacing: FlowseedSpacing.spacingXS) {
            Image(systemName: "leaf.fill")
                .foregroundColor(.flowseedPrimary)
                .font(.system(size: 14))

            Text(text)
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray800)
        }
    }
}
