import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var users: [User]
    @State private var notificationManager = NotificationManager.shared
    @State private var showResetAlert = false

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
                    Text("Settings")
                        .font(FlowseedTypography.title1())
                        .foregroundColor(.neutralGray900)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, FlowseedSpacing.spacingL)

                    // Profile Card
                    if let user = currentUser, let seed = user.seed {
                        ProfileCard(user: user, seed: seed)
                    }

                    // Preferences
                    PreferencesCard(user: currentUser, notificationManager: notificationManager)

                    // About & Actions
                    ActionsCard(showResetAlert: $showResetAlert)

                    Spacer(minLength: FlowseedSpacing.spacing2XL)
                }
                .padding(.horizontal, FlowseedSpacing.spacingL)
            }
        }
        .alert("Reset All Data?", isPresented: $showResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                resetAllData()
            }
        } message: {
            Text("This will delete all your progress and start fresh. This cannot be undone.")
        }
    }

    private func resetAllData() {
        // Delete all data
        let userDescriptor = FetchDescriptor<User>()
        let seedDescriptor = FetchDescriptor<Seed>()
        let hobbyDescriptor = FetchDescriptor<Hobby>()
        let missionDescriptor = FetchDescriptor<Mission>()
        let streakDescriptor = FetchDescriptor<Streak>()

        do {
            let users = try modelContext.fetch(userDescriptor)
            let seeds = try modelContext.fetch(seedDescriptor)
            let hobbies = try modelContext.fetch(hobbyDescriptor)
            let missions = try modelContext.fetch(missionDescriptor)
            let streaks = try modelContext.fetch(streakDescriptor)

            users.forEach { modelContext.delete($0) }
            seeds.forEach { modelContext.delete($0) }
            hobbies.forEach { modelContext.delete($0) }
            missions.forEach { modelContext.delete($0) }
            streaks.forEach { modelContext.delete($0) }

            try modelContext.save()
            print("✅ All data reset")
        } catch {
            print("❌ Error resetting data: \(error)")
        }
    }
}

struct ProfileCard: View {
    let user: User
    let seed: Seed

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            HStack(spacing: FlowseedSpacing.spacingM) {
                MascotView(
                    stage: seed.stage,
                    color: seed.color,
                    size: 60
                )

                VStack(alignment: .leading, spacing: 4) {
                    Text(user.name)
                        .font(FlowseedTypography.title2())
                        .foregroundColor(.neutralGray900)

                    Text("\(seed.name) • \(seed.stage.rawValue)")
                        .font(FlowseedTypography.callout())
                        .foregroundColor(.neutralGray600)
                }

                Spacer()
            }
        }
    }
}

struct PreferencesCard: View {
    let user: User?
    var notificationManager: NotificationManager

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingM) {
                Text("Preferences")
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray900)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // Notifications toggle
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Daily Reminders")
                            .font(FlowseedTypography.body())
                            .foregroundColor(.neutralGray900)

                        Text("Get notified about your missions")
                            .font(FlowseedTypography.caption())
                            .foregroundColor(.neutralGray600)
                    }

                    Spacer()

                    Toggle("", isOn: .constant(notificationManager.isAuthorized))
                        .labelsHidden()
                        .disabled(true)
                }

                Divider()

                // Notification time
                if let user = user {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Reminder Time")
                                .font(FlowseedTypography.body())
                                .foregroundColor(.neutralGray900)

                            Text(formatTime(user.preferredTime))
                                .font(FlowseedTypography.callout())
                                .foregroundColor(.flowseedPrimary)
                        }

                        Spacer()
                    }
                }

                Divider()

                // Energy level
                if let user = user {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Energy Level")
                                .font(FlowseedTypography.body())
                                .foregroundColor(.neutralGray900)

                            Text(user.energyLevel.rawValue)
                                .font(FlowseedTypography.callout())
                                .foregroundColor(.flowseedPrimary)
                        }

                        Spacer()

                        Text(user.energyLevel.emoji)
                            .font(.system(size: 24))
                    }
                }
            }
        }
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct ActionsCard: View {
    @Binding var showResetAlert: Bool

    var body: some View {
        FlowseedCard(padding: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingM) {
                Text("About & Support")
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray900)
                    .frame(maxWidth: .infinity, alignment: .leading)

                ActionRow(
                    icon: "info.circle",
                    title: "About Flowseed",
                    color: .flowseedPrimary
                ) {
                    // Open about screen
                }

                ActionRow(
                    icon: "heart.fill",
                    title: "Rate Us",
                    color: .accentPink
                ) {
                    // Open App Store rating
                }

                ActionRow(
                    icon: "envelope.fill",
                    title: "Send Feedback",
                    color: .accentSky
                ) {
                    // Open feedback form
                }

                Divider()

                ActionRow(
                    icon: "arrow.counterclockwise",
                    title: "Reset All Data",
                    color: .red
                ) {
                    showResetAlert = true
                }

                // App version
                Text("Flowseed v1.0.0")
                    .font(FlowseedTypography.caption())
                    .foregroundColor(.neutralGray500)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, FlowseedSpacing.spacingXS)
            }
        }
    }
}

struct ActionRow: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(color)
                    .frame(width: 30)

                Text(title)
                    .font(FlowseedTypography.body())
                    .foregroundColor(.neutralGray900)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.neutralGray400)
            }
            .contentShape(Rectangle())
        }
    }
}
