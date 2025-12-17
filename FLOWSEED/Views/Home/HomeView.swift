import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var users: [User]
    @State private var missionViewModel = MissionViewModel()
    @State private var evolutionManager = SeedEvolutionManager.shared
    @State private var showTimer = false
    @State private var showMissionSelection = false
    @State private var missionOptions: (core: Mission, gentle: Mission, challenge: Mission)?

    private var currentUser: User? {
        users.first
    }

    var body: some View {
        ZStack {
            // Background
            if let seed = currentUser?.seed {
                FlowseedGradients.gradient(for: seed.color)
                    .ignoresSafeArea()
            } else {
                FlowseedGradients.mintBloom
                    .ignoresSafeArea()
            }

            ScrollView {
                VStack(spacing: FlowseedSpacing.spacingL) {
                    // Header
                    HeaderView(user: currentUser)
                        .padding(.top, FlowseedSpacing.spacingL)

                    // Mascot
                    if let seed = currentUser?.seed {
                        MascotSection(seed: seed)
                    }

                    // Mission Card
                    if let user = currentUser {
                        MissionCardView(
                            user: user,
                            missionViewModel: missionViewModel,
                            showTimer: $showTimer,
                            showMissionSelection: $showMissionSelection,
                            hasMissionOptions: missionOptions != nil
                        )
                    }

                    // Streak Display
                    if let streak = currentUser?.streak {
                        StreakCardView(streak: streak)
                    }

                    Spacer(minLength: FlowseedSpacing.spacing2XL)
                }
                .padding(.horizontal, FlowseedSpacing.spacingL)
            }

            // Evolution Animation Overlay
            if evolutionManager.showEvolutionAnimation {
                EvolutionOverlay(message: evolutionManager.evolutionMessage)
            }
        }
        .fullScreenCover(isPresented: $showTimer) {
            if let mission = missionViewModel.currentMission,
               let user = currentUser {
                TimerView(
                    mission: mission,
                    user: user,
                    viewModel: missionViewModel,
                    isPresented: $showTimer
                )
            }
        }
        .sheet(isPresented: $showMissionSelection) {
            if let user = currentUser,
               let options = missionOptions {
                MissionSelectionSheet(
                    user: user,
                    missionOptions: options,
                    selectedMission: Binding(
                        get: { missionViewModel.currentMission },
                        set: { newMission in
                            if let mission = newMission {
                                missionViewModel.currentMission = mission
                                showTimer = true
                            }
                        }
                    )
                )
            }
        }
        .onAppear {
            loadMission()
        }
    }

    private func loadMission() {
        guard let user = currentUser else { return }

        // Check if today's mission exists
        let today = Calendar.current.startOfDay(for: Date())
        let todaysMission = user.missions.first { mission in
            Calendar.current.isDate(mission.date, inSameDayAs: today) && !mission.isCompleted
        }

        if todaysMission != nil {
            // Load existing mission
            missionViewModel.loadTodaysMission(from: user.missions)
        } else {
            // Generate new mission options for selection
            let generator = MissionGenerator.shared
            if let options = generator.generateMissionOptions(
                for: user.hobbies,
                energyLevel: user.energyLevel,
                existingMissions: user.missions
            ) {
                missionOptions = options
                // Don't show selection automatically - let user tap mission card
            }
        }
    }
}

struct HeaderView: View {
    let user: User?

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                if let user = user {
                    Text("Hello, \(user.name)")
                        .font(FlowseedTypography.title2())
                        .foregroundColor(.neutralGray900)

                    Text("Let's grow together today 🌱")
                        .font(FlowseedTypography.callout())
                        .foregroundColor(.neutralGray700)
                } else {
                    Text("Welcome")
                        .font(FlowseedTypography.title2())
                        .foregroundColor(.neutralGray900)
                }
            }

            Spacer()
        }
    }
}

struct MascotSection: View {
    let seed: Seed

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingS) {
            MascotView(
                stage: seed.stage,
                color: seed.color,
                size: 150
            )

            Text(seed.name)
                .font(FlowseedTypography.title2())
                .foregroundColor(.neutralGray900)

            Text(seed.stage.description)
                .font(FlowseedTypography.callout())
                .foregroundColor(.neutralGray600)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, FlowseedSpacing.spacingL)
    }
}

struct MissionCardView: View {
    let user: User
    var missionViewModel: MissionViewModel
    @Binding var showTimer: Bool
    @Binding var showMissionSelection: Bool
    let hasMissionOptions: Bool

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            if let mission = missionViewModel.currentMission {
                // Mission selected - show it
                VStack(alignment: .leading, spacing: FlowseedSpacing.spacingM) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Today's Mission")
                                .font(FlowseedTypography.caption())
                                .foregroundColor(.neutralGray600)

                            HStack(spacing: FlowseedSpacing.spacing2XS) {
                                Text(mission.type.emoji)
                                    .font(.system(size: 18))

                                Text(mission.hobbyName)
                                    .font(FlowseedTypography.title3())
                                    .foregroundColor(.flowseedPrimary)
                            }
                        }

                        Spacer()

                        Text("\(mission.durationMinutes) min")
                            .font(FlowseedTypography.callout())
                            .foregroundColor(.neutralGray700)
                            .padding(.horizontal, FlowseedSpacing.spacingXS)
                            .padding(.vertical, FlowseedSpacing.spacing3XS)
                            .background(Color.neutralGray100)
                            .cornerRadius(FlowseedRadius.medium)
                    }

                    Text(mission.missionDescription)
                        .font(FlowseedTypography.body())
                        .foregroundColor(.neutralGray800)

                    FlowseedButton(title: "Start Mission", style: .primary) {
                        showTimer = true
                    }
                }
            } else if hasMissionOptions {
                // No mission selected yet - show choice button
                VStack(spacing: FlowseedSpacing.spacingM) {
                    Text("🌱")
                        .font(.system(size: 40))

                    Text("Ready for Today's Mission?")
                        .font(FlowseedTypography.title3())
                        .foregroundColor(.neutralGray900)

                    Text("Choose from 3 personalized options")
                        .font(FlowseedTypography.callout())
                        .foregroundColor(.neutralGray600)

                    FlowseedButton(title: "Choose Your Mission", style: .primary) {
                        showMissionSelection = true
                    }
                }
            } else {
                // Completed for today
                VStack(spacing: FlowseedSpacing.spacingM) {
                    Text("🎉")
                        .font(.system(size: 40))

                    Text("You've completed today's mission!")
                        .font(FlowseedTypography.title3())
                        .foregroundColor(.neutralGray900)

                    Text("Come back tomorrow for a new one")
                        .font(FlowseedTypography.callout())
                        .foregroundColor(.neutralGray600)
                }
            }
        }
    }
}

struct StreakCardView: View {
    let streak: Streak

    var body: some View {
        VStack(alignment: .leading, spacing: FlowseedSpacing.spacingS) {
            // Main streak display
            HStack(spacing: FlowseedSpacing.spacingM) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Current Streak")
                        .font(FlowseedTypography.caption())
                        .foregroundColor(.neutralGray600)

                    HStack(spacing: FlowseedSpacing.spacing2XS) {
                        Text("\(streak.currentStreak)")
                            .font(FlowseedTypography.title1())
                            .foregroundColor(.flowseedPrimary)

                        Text("days")
                            .font(FlowseedTypography.body())
                            .foregroundColor(.neutralGray700)
                    }
                }

                Spacer()

                VStack(spacing: FlowseedSpacing.spacing2XS) {
                    Text(streak.streakStatus.emoji)
                        .font(.system(size: 40))

                    if streak.freePassesLeftThisMonth > 0 {
                        Text("💛 \(streak.freePassesLeftThisMonth) passes left")
                            .font(FlowseedTypography.caption())
                            .foregroundColor(.neutralGray600)
                    }
                }
            }

            // Compassionate message
            if !streak.compassionateMessage.isEmpty {
                Text(streak.compassionateMessage)
                    .font(FlowseedTypography.callout())
                    .foregroundColor(.neutralGray700)
                    .padding(.top, FlowseedSpacing.spacing2XS)
            }
        }
        .padding(FlowseedSpacing.spacingM)
        .background(Color.white.opacity(0.7))
        .cornerRadius(FlowseedRadius.large)
    }
}

struct EvolutionOverlay: View {
    let message: String

    var body: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()

            VStack(spacing: FlowseedSpacing.spacingL) {
                Text("✨")
                    .font(.system(size: 80))

                Text(message)
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, FlowseedSpacing.spacingXL)
            }
        }
        .transition(.opacity)
    }
}
