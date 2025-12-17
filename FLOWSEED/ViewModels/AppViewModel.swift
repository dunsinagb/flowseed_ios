import Foundation
import SwiftUI
import SwiftData

@MainActor
@Observable
class AppViewModel {
    var currentUser: User?
    var hasCompletedOnboarding = false
    var currentTab = 0

    func loadUser(from modelContext: ModelContext) {
        let descriptor = FetchDescriptor<User>()
        do {
            let users = try modelContext.fetch(descriptor)
            if let user = users.first {
                currentUser = user
                hasCompletedOnboarding = user.hasCompletedOnboarding
            } else {
                hasCompletedOnboarding = false
            }
        } catch {
            print("Error loading user: \(error)")
            hasCompletedOnboarding = false
        }
    }

    func generateDailyMissionIfNeeded(modelContext: ModelContext) {
        guard let user = currentUser else { return }

        // Check if we need to generate a new mission
        let generator = MissionGenerator.shared
        let shouldGenerate = generator.shouldGenerateNewMission(existingMissions: user.missions)

        if shouldGenerate {
            if let newMission = generator.generateDailyMission(
                for: user.hobbies,
                energyLevel: user.energyLevel,
                existingMissions: user.missions
            ) {
                user.missions.append(newMission)
                modelContext.insert(newMission)

                do {
                    try modelContext.save()
                    print("✅ New daily mission generated")
                } catch {
                    print("❌ Error saving mission: \(error)")
                }
            }
        }
    }

    func resetOnboarding(modelContext: ModelContext) {
        // Delete all existing data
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

            // Reset state
            currentUser = nil
            hasCompletedOnboarding = false

            print("✅ All data cleared for fresh onboarding")
        } catch {
            print("❌ Error resetting data: \(error)")
        }
    }
}
