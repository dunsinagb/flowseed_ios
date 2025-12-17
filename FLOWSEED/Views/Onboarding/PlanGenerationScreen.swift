import SwiftUI

struct PlanGenerationScreen: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingXL) {
            Spacer()

            ZStack {
                // Rotating circles
                ForEach(0..<3) { index in
                    Circle()
                        .stroke(Color.flowseedPrimary.opacity(0.3), lineWidth: 2)
                        .frame(width: 60 + CGFloat(index * 30), height: 60 + CGFloat(index * 30))
                }

                Text("✨")
                    .font(.system(size: 40))
            }

            Text("Crafting your perfect\ngrowth plan...")
                .font(FlowseedTypography.title1())
                .foregroundColor(.neutralGray900)
                .multilineTextAlignment(.center)

            Text("Personalizing missions based on your preferences")
                .font(FlowseedTypography.callout())
                .foregroundColor(.neutralGray600)
                .multilineTextAlignment(.center)
                .padding(.horizontal, FlowseedSpacing.spacingXL)

            Spacer()
        }
        .onAppear {
            Task {
                await viewModel.simulatePlanGeneration()
                viewModel.nextStep()
            }
        }
    }
}
