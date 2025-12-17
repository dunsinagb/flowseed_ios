import SwiftUI
import SwiftData

struct OnboardingFlow: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = OnboardingViewModel()
    @Binding var isComplete: Bool

    var body: some View {
        ZStack {
            // Background gradient
            FlowseedGradients.gradient(for: viewModel.selectedSeedColor)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress bar
                if viewModel.currentStep > 0 {
                    ProgressView(value: viewModel.progress)
                        .tint(.flowseedPrimary)
                        .padding(.horizontal, FlowseedSpacing.spacingL)
                        .padding(.top, FlowseedSpacing.spacingS)
                }

                // Content
                OnboardingContent(viewModel: viewModel)
            }
        }
        .onChange(of: viewModel.isComplete) { _, newValue in
            if newValue {
                viewModel.completeOnboarding(modelContext: modelContext)
                isComplete = true
            }
        }
    }
}

struct OnboardingContent: View {
    @Bindable var viewModel: OnboardingViewModel

    var body: some View {
        TabView(selection: $viewModel.currentStep) {
            // Stage 1: Emotional Hook
            SplashScreen(viewModel: viewModel)
                .tag(0)

            IntroductionScreen(viewModel: viewModel)
                .tag(1)

            ValuePropositionScreen(viewModel: viewModel)
                .tag(2)

            // Stage 2: Seed Creation
            SeedIntroScreen(viewModel: viewModel)
                .tag(3)

            ColorSelectionScreen(viewModel: viewModel)
                .tag(4)

            PersonalitySelectionScreen(viewModel: viewModel)
                .tag(5)

            SeedNamingScreen(viewModel: viewModel)
                .tag(6)

            UserNameScreen(viewModel: viewModel)
                .tag(7)

            // Stage 3: User Profile
            GoalsScreen(viewModel: viewModel)
                .tag(8)

            EnergyExplanationScreen(viewModel: viewModel)
                .tag(9)

            HobbySelectionScreen(viewModel: viewModel)
                .tag(10)

            TimeSelectionScreen(viewModel: viewModel)
                .tag(11)

            EnergyLevelScreen(viewModel: viewModel)
                .tag(12)

            // Stage 4: Permissions & Magic
            NotificationPermissionScreen(viewModel: viewModel)
                .tag(13)

            PlanGenerationScreen(viewModel: viewModel)
                .tag(14)

            PlanReadyScreen(viewModel: viewModel)
                .tag(15)

            // Stage 5: Start
            FinalWelcomeScreen(viewModel: viewModel)
                .tag(16)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .simultaneousGesture(
            DragGesture()
                .onChanged { _ in }
        )
    }
}
