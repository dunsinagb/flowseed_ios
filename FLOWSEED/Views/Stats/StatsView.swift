import SwiftUI
import SwiftData

struct StatsView: View {
    @Query private var users: [User]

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
                    Text("Your Progress")
                        .font(FlowseedTypography.title1())
                        .foregroundColor(.neutralGray900)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, FlowseedSpacing.spacingL)

                    // Mascot Growth
                    if let seed = currentUser?.seed {
                        GrowthCard(seed: seed)
                    }

                    // Streak Stats
                    if let streak = currentUser?.streak {
                        StreakStatsCard(streak: streak)
                    }

                    // Mission Stats
                    if let user = currentUser {
                        MissionStatsCard(missions: user.missions)
                    }

                    // Hobby Breakdown
                    if let user = currentUser {
                        HobbyBreakdownCard(hobbies: user.hobbies)
                    }

                    Spacer(minLength: FlowseedSpacing.spacing2XL)
                }
                .padding(.horizontal, FlowseedSpacing.spacingL)
            }
        }
    }
}

struct GrowthCard: View {
    let seed: Seed

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingM) {
                Text("Growth Journey")
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray900)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: FlowseedSpacing.spacingL) {
                    MascotView(
                        stage: seed.stage,
                        color: seed.color,
                        size: 80
                    )

                    VStack(alignment: .leading, spacing: FlowseedSpacing.spacing2XS) {
                        Text(seed.name)
                            .font(FlowseedTypography.title2())
                            .foregroundColor(.neutralGray900)

                        Text(seed.stage.rawValue)
                            .font(FlowseedTypography.body())
                            .foregroundColor(.flowseedPrimary)

                        Text("\(seed.experiencePoints) XP")
                            .font(FlowseedTypography.callout())
                            .foregroundColor(.neutralGray600)
                    }

                    Spacer()
                }

                // Progress to next stage
                if let nextStage = seed.stage.nextStage {
                    VStack(alignment: .leading, spacing: FlowseedSpacing.spacing2XS) {
                        HStack {
                            Text("Next: \(nextStage.rawValue)")
                                .font(FlowseedTypography.caption())
                                .foregroundColor(.neutralGray600)

                            Spacer()

                            Text("\(seed.experiencePoints)/\(nextStage.experienceRequired)")
                                .font(FlowseedTypography.caption())
                                .foregroundColor(.neutralGray600)
                        }

                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: FlowseedRadius.base)
                                    .fill(Color.neutralGray200)
                                    .frame(height: 8)

                                RoundedRectangle(cornerRadius: FlowseedRadius.base)
                                    .fill(Color.flowseedPrimary)
                                    .frame(
                                        width: geometry.size.width * min(Double(seed.experiencePoints) / Double(nextStage.experienceRequired), 1.0),
                                        height: 8
                                    )
                            }
                        }
                        .frame(height: 8)
                    }
                }
            }
        }
    }
}

struct StreakStatsCard: View {
    let streak: Streak

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingM) {
                Text("Streaks & Milestones")
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray900)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: FlowseedSpacing.spacingL) {
                    StatBox(
                        value: "\(streak.currentStreak)",
                        label: "Current Streak",
                        icon: "🔥"
                    )

                    StatBox(
                        value: "\(streak.longestStreak)",
                        label: "Longest Streak",
                        icon: "⭐️"
                    )

                    StatBox(
                        value: "\(streak.totalMissionsCompleted)",
                        label: "Total Missions",
                        icon: "✨"
                    )
                }
            }
        }
    }
}

struct StatBox: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacing2XS) {
            Text(icon)
                .font(.system(size: 24))

            Text(value)
                .font(FlowseedTypography.title2())
                .foregroundColor(.flowseedPrimary)

            Text(label)
                .font(FlowseedTypography.caption())
                .foregroundColor(.neutralGray600)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}

struct MissionStatsCard: View {
    let missions: [Mission]

    private var completedMissions: [Mission] {
        missions.filter { $0.isCompleted }
    }

    private var completionRate: Double {
        guard !missions.isEmpty else { return 0 }
        return Double(completedMissions.count) / Double(missions.count)
    }

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingM) {
                Text("Mission Stats")
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray900)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(completedMissions.count)")
                            .font(FlowseedTypography.title1())
                            .foregroundColor(.flowseedPrimary)

                        Text("Missions Completed")
                            .font(FlowseedTypography.callout())
                            .foregroundColor(.neutralGray600)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text("\(Int(completionRate * 100))%")
                            .font(FlowseedTypography.title2())
                            .foregroundColor(.neutralGray800)

                        Text("Success Rate")
                            .font(FlowseedTypography.callout())
                            .foregroundColor(.neutralGray600)
                    }
                }
            }
        }
    }
}

struct HobbyBreakdownCard: View {
    let hobbies: [Hobby]

    private var selectedHobbies: [Hobby] {
        hobbies.filter { $0.isSelected }.sorted { $0.completedCount > $1.completedCount }
    }

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingM) {
                Text("Hobby Breakdown")
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray900)
                    .frame(maxWidth: .infinity, alignment: .leading)

                if selectedHobbies.isEmpty {
                    Text("No hobbies selected yet")
                        .font(FlowseedTypography.callout())
                        .foregroundColor(.neutralGray600)
                } else {
                    VStack(spacing: FlowseedSpacing.spacingS) {
                        ForEach(selectedHobbies, id: \.id) { hobby in
                            HobbyRow(hobby: hobby)
                        }
                    }
                }
            }
        }
    }
}

struct HobbyRow: View {
    let hobby: Hobby

    var body: some View {
        HStack {
            Image(systemName: hobby.iconName)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.flowseedPrimary)
                .frame(width: 30)

            Text(hobby.name)
                .font(FlowseedTypography.body())
                .foregroundColor(.neutralGray800)

            Spacer()

            Text("\(hobby.completedCount)")
                .font(FlowseedTypography.bodyMedium())
                .foregroundColor(.flowseedPrimary)
                .frame(minWidth: 30)
        }
        .padding(.vertical, FlowseedSpacing.spacing3XS)
    }
}
