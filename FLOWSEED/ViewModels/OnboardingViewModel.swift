import Foundation
import SwiftUI
import SwiftData

@MainActor
@Observable
class OnboardingViewModel {
    var currentStep = 0
    var isComplete = false

    // Seed creation
    var selectedSeedColor: SeedColor = .mint
    var selectedPersonality: SeedPersonality = .cheerful
    var seedName = ""

    // User profile
    var userName = ""
    var selectedHobbies: Set<String> = []
    var customHobbies: [(name: String, category: HobbyCategory, icon: String, why: String)] = []
    var selectedEnergyLevel: EnergyLevel = .medium
    var preferredTime = Calendar.current.date(bySettingHour: 19, minute: 0, second: 0, of: Date()) ?? Date()

    // States
    var showingTimePicker = false
    var isGeneratingPlan = false

    let totalSteps = 17 // Updated to match actual onboarding flow

    var progress: Double {
        return Double(currentStep) / Double(totalSteps)
    }

    func nextStep() {
        print("🔍 nextStep() called - current: \(currentStep), total: \(totalSteps)")
        if currentStep < totalSteps {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                currentStep += 1
                print("✅ Advanced to step \(currentStep)")
            }
        } else {
            print("⚠️ Already at final step")
        }
    }

    func previousStep() {
        if currentStep > 0 {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                currentStep -= 1
            }
        }
    }

    func skipToStep(_ step: Int) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            currentStep = step
        }
    }

    func toggleHobby(_ hobby: String) {
        if selectedHobbies.contains(hobby) {
            selectedHobbies.remove(hobby)
        } else {
            selectedHobbies.insert(hobby)
        }
    }

    func isHobbySelected(_ hobby: String) -> Bool {
        return selectedHobbies.contains(hobby)
    }

    func canProceed(from step: Int) -> Bool {
        switch step {
        case 4: // Seed color selection
            return true
        case 5: // Personality selection
            return true
        case 6: // Seed name
            return !seedName.trimmingCharacters(in: .whitespaces).isEmpty
        case 7: // User name
            return !userName.trimmingCharacters(in: .whitespaces).isEmpty
        case 10: // Hobby selection
            return !selectedHobbies.isEmpty
        default:
            return true
        }
    }

    func simulatePlanGeneration() async {
        isGeneratingPlan = true
        try? await Task.sleep(nanoseconds: 2_500_000_000) // 2.5 seconds
        isGeneratingPlan = false
    }

    func completeOnboarding(
        modelContext: ModelContext
    ) {
        // Create User
        let user = User(
            name: userName,
            energyLevel: selectedEnergyLevel,
            preferredTime: preferredTime,
            hasCompletedOnboarding: true
        )

        // Create Seed
        let seed = Seed(
            name: seedName,
            color: selectedSeedColor,
            personality: selectedPersonality,
            stage: .seedling
        )

        seed.user = user
        user.seed = seed

        // Create Streak
        let streak = Streak()
        streak.user = user
        user.streak = streak

        // Create selected hobbies (preset)
        let predefinedHobbies = PredefinedHobbies.all
        for hobbyName in selectedHobbies {
            if let predefined = predefinedHobbies.first(where: { $0.name == hobbyName }) {
                let hobby = Hobby(
                    name: predefined.name,
                    category: predefined.category,
                    isSelected: true,
                    iconName: predefined.icon,
                    isCustom: false
                )
                user.hobbies.append(hobby)
                modelContext.insert(hobby)
            }
        }

        // Create custom hobbies
        for customHobby in customHobbies where selectedHobbies.contains(customHobby.name) {
            let hobby = Hobby(
                name: customHobby.name,
                category: customHobby.category,
                isSelected: true,
                iconName: customHobby.icon,
                isCustom: true,
                userWhy: customHobby.why.isEmpty ? nil : customHobby.why
            )
            user.hobbies.append(hobby)
            modelContext.insert(hobby)
        }

        // Insert into context
        modelContext.insert(user)
        modelContext.insert(seed)
        modelContext.insert(streak)

        // Save
        do {
            try modelContext.save()
            print("✅ Onboarding data saved successfully")
        } catch {
            print("❌ Error saving onboarding data: \(error)")
        }

        // Schedule notifications
        Task {
            let granted = await NotificationManager.shared.requestAuthorization()
            if granted {
                NotificationManager.shared.scheduleDailyMissionNotification(at: preferredTime)
            }
        }

        isComplete = true
    }
}
