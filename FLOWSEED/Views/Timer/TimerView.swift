import SwiftUI
import SwiftData

struct TimerView: View {
    @Environment(\.modelContext) private var modelContext
    let mission: Mission
    let user: User
    var viewModel: MissionViewModel
    @Binding var isPresented: Bool

    @State private var showCompletionAnimation = false
    @State private var showEarlyCompletionSheet = false
    @State private var missionFeedback: MissionFeedback?

    var body: some View {
        ZStack {
            // Background gradient
            if let seed = user.seed {
                FlowseedGradients.gradient(for: seed.color)
                    .ignoresSafeArea()
            } else {
                FlowseedGradients.pinkPetal
                    .ignoresSafeArea()
            }

            if !showCompletionAnimation {
                // Timer Content
                VStack(spacing: FlowseedSpacing.spacing2XL) {
                    // Close button
                    HStack {
                        Button {
                            viewModel.stopTimer()
                            isPresented = false
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 20, weight: .medium))
                                .foregroundColor(.neutralGray700)
                                .frame(width: 40, height: 40)
                                .background(Color.white.opacity(0.7))
                                .cornerRadius(FlowseedRadius.xxxl)
                        }

                        Spacer()
                    }
                    .padding(.horizontal, FlowseedSpacing.spacingL)
                    .padding(.top, FlowseedSpacing.spacingL)

                    Spacer()

                    // Mascot floating
                    if let seed = user.seed {
                        MascotView(
                            stage: seed.stage,
                            color: seed.color,
                            size: 100
                        )
                    }

                    // Mission description
                    Text(mission.missionDescription)
                        .font(FlowseedTypography.title2())
                        .foregroundColor(.neutralGray900)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, FlowseedSpacing.spacingXL)

                    // Radial Timer
                    RadialTimerView(
                        progress: viewModel.progress,
                        timeRemaining: viewModel.timeRemainingFormatted
                    )
                    .frame(width: 200, height: 200)

                    Spacer()

                    // Control buttons
                    VStack(spacing: FlowseedSpacing.spacingS) {
                        if viewModel.isTimerRunning {
                            // Primary: I'm Done Early
                            FlowseedButton(
                                title: "✓ I'm Done Early",
                                style: .primary
                            ) {
                                showEarlyCompletionSheet = true
                            }
                            .padding(.horizontal, FlowseedSpacing.spacingL)

                            // Secondary: Skip Mission
                            FlowseedSmallButton(title: "Skip This Mission") {
                                viewModel.stopTimer()
                                isPresented = false
                            }
                        } else {
                            // Start button
                            FlowseedButton(
                                title: "Start Mission",
                                style: .primary
                            ) {
                                viewModel.startTimer(duration: mission.durationMinutes)
                            }
                            .padding(.horizontal, FlowseedSpacing.spacingL)
                        }
                    }
                    .padding(.bottom, FlowseedSpacing.spacing2XL)
                }
            } else {
                // Completion Animation
                CompletionAnimationView(
                    seed: user.seed,
                    onComplete: {
                        isPresented = false
                    }
                )
            }
        }
        .onChange(of: viewModel.showCompletionAnimation) { _, newValue in
            if newValue {
                showCompletionAnimation = true
                viewModel.completeMission(
                    mission: mission,
                    user: user,
                    modelContext: modelContext
                )
            }
        }
        .sheet(isPresented: $showEarlyCompletionSheet) {
            EarlyCompletionFeedbackSheet(
                timeRemaining: viewModel.timeRemaining,
                onComplete: { feedback in
                    missionFeedback = feedback
                    viewModel.skipTimer()
                    showEarlyCompletionSheet = false
                }
            )
            .presentationDetents([.height(300)])
        }
    }
}

enum MissionFeedback: String, CaseIterable {
    case great = "Felt Great"
    case good = "Just Right"
    case challenging = "Challenging"
    case tooEasy = "Too Easy"

    var emoji: String {
        switch self {
        case .great: return "😊"
        case .good: return "🙂"
        case .challenging: return "😅"
        case .tooEasy: return "😴"
        }
    }
}

struct EarlyCompletionFeedbackSheet: View {
    let timeRemaining: TimeInterval
    let onComplete: (MissionFeedback) -> Void
    @Environment(\.dismiss) private var dismiss

    var timeRemainingFormatted: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return "\(minutes):\(String(format: "%02d", seconds))"
    }

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingXS) {
                Text("You finished early!")
                    .font(FlowseedTypography.title2())
                    .foregroundColor(.neutralGray900)

                Text("With \(timeRemainingFormatted) left")
                    .font(FlowseedTypography.body())
                    .foregroundColor(.neutralGray600)
            }
            .padding(.top, FlowseedSpacing.spacingL)

            VStack(spacing: FlowseedSpacing.spacingXS) {
                Text("How did it feel?")
                    .font(FlowseedTypography.bodyMedium())
                    .foregroundColor(.neutralGray800)

                Text("Helps us adjust future missions")
                    .font(FlowseedTypography.caption())
                    .foregroundColor(.neutralGray500)
            }

            VStack(spacing: FlowseedSpacing.spacingXS) {
                ForEach(MissionFeedback.allCases, id: \.self) { feedback in
                    Button {
                        onComplete(feedback)
                    } label: {
                        HStack {
                            Text(feedback.emoji)
                                .font(.system(size: 24))

                            Text(feedback.rawValue)
                                .font(FlowseedTypography.body())
                                .foregroundColor(.neutralGray900)

                            Spacer()

                            Image(systemName: "arrow.right")
                                .foregroundColor(.neutralGray400)
                        }
                        .padding(FlowseedSpacing.spacingS)
                        .background(Color.neutralGray100)
                        .cornerRadius(FlowseedRadius.large)
                    }
                }
            }
            .padding(.horizontal, FlowseedSpacing.spacingL)

            Spacer()
        }
    }
}

struct RadialTimerView: View {
    let progress: Double
    let timeRemaining: String

    var body: some View {
        ZStack {
            // Background circle
            Circle()
                .stroke(Color.white.opacity(0.3), lineWidth: 12)

            // Progress circle
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    Color.flowseedPrimary,
                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 1.0), value: progress)

            // Time display
            VStack(spacing: 4) {
                Text(timeRemaining)
                    .font(FlowseedTypography.largeTitle())
                    .foregroundColor(.neutralGray900)

                Text("remaining")
                    .font(FlowseedTypography.caption())
                    .foregroundColor(.neutralGray600)
            }
        }
    }
}
