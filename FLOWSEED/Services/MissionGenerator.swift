import Foundation
import SwiftData

@MainActor
class MissionGenerator {
    static let shared = MissionGenerator()

    private init() {}

    // Generate 3 mission options for user to choose from
    func generateMissionOptions(
        for hobbies: [Hobby],
        energyLevel: EnergyLevel,
        existingMissions: [Mission]
    ) -> (core: Mission, gentle: Mission, challenge: Mission)? {
        // Filter selected hobbies
        let selectedHobbies = hobbies.filter { $0.isSelected }

        guard !selectedHobbies.isEmpty else {
            return nil
        }

        // Select a random hobby (weighted by least completed)
        let selectedHobby = selectHobby(from: selectedHobbies)

        // Get enhanced mission template for the hobby
        guard let template = EnhancedMissionTemplates.getTemplate(for: selectedHobby.name) else {
            return createGenericMissionOptions(for: selectedHobby, energyLevel: energyLevel)
        }

        // Create core mission
        let coreDescription = template.coreTemplates.randomElement() ?? "Complete a tiny action"
        let coreDuration = adjustDuration(baseDuration: template.baseDuration, energyLevel: energyLevel)
        let coreMission = Mission(
            hobbyID: selectedHobby.id,
            hobbyName: selectedHobby.name,
            missionDescription: coreDescription,
            durationMinutes: coreDuration,
            date: Date(),
            type: .core,
            difficultyLevel: 2
        )

        // Create gentle mission
        let gentleDescription = template.gentleTemplates.randomElement() ?? "Take it easy with \(selectedHobby.name.lowercased())"
        let gentleDuration = max(1, coreDuration - 1)
        let gentleMission = Mission(
            hobbyID: selectedHobby.id,
            hobbyName: selectedHobby.name,
            missionDescription: gentleDescription,
            durationMinutes: gentleDuration,
            date: Date(),
            type: .gentle,
            difficultyLevel: 1
        )

        // Create challenge mission
        let challengeDescription = template.challengeTemplates.randomElement() ?? "Challenge yourself with \(selectedHobby.name.lowercased())"
        let challengeDuration = coreDuration + 2
        let challengeMission = Mission(
            hobbyID: selectedHobby.id,
            hobbyName: selectedHobby.name,
            missionDescription: challengeDescription,
            durationMinutes: challengeDuration,
            date: Date(),
            type: .challenge,
            difficultyLevel: 4
        )

        return (core: coreMission, gentle: gentleMission, challenge: challengeMission)
    }

    // Legacy method for backward compatibility
    func generateDailyMission(
        for hobbies: [Hobby],
        energyLevel: EnergyLevel,
        existingMissions: [Mission]
    ) -> Mission? {
        guard let options = generateMissionOptions(for: hobbies, energyLevel: energyLevel, existingMissions: existingMissions) else {
            return nil
        }
        return options.core
    }

    private func selectHobby(from hobbies: [Hobby]) -> Hobby {
        // Weight selection towards hobbies with fewer completions
        let sorted = hobbies.sorted { $0.completedCount < $1.completedCount }

        // Higher chance for less completed hobbies
        let random = Int.random(in: 0..<100)

        if random < 60 && !sorted.isEmpty {
            // 60% chance to pick least completed
            return sorted[0]
        } else if random < 85 && sorted.count > 1 {
            // 25% chance for second least
            return sorted[1]
        } else {
            // 15% random selection
            return sorted.randomElement() ?? hobbies.first!
        }
    }

    private func adjustDuration(baseDuration: Int, energyLevel: EnergyLevel) -> Int {
        switch energyLevel {
        case .low:
            return max(1, baseDuration - 1)
        case .medium:
            return baseDuration
        case .high:
            return baseDuration + 1
        }
    }

    private func createGenericMission(for hobby: Hobby, energyLevel: EnergyLevel) -> Mission {
        let duration = adjustDuration(baseDuration: 2, energyLevel: energyLevel)

        return Mission(
            hobbyID: hobby.id,
            hobbyName: hobby.name,
            missionDescription: "Take \(duration) minutes for \(hobby.name.lowercased())",
            durationMinutes: duration,
            date: Date()
        )
    }

    private func createGenericMissionOptions(for hobby: Hobby, energyLevel: EnergyLevel) -> (core: Mission, gentle: Mission, challenge: Mission) {
        let baseDuration = adjustDuration(baseDuration: 2, energyLevel: energyLevel)

        let core = Mission(
            hobbyID: hobby.id,
            hobbyName: hobby.name,
            missionDescription: "Spend \(baseDuration) minutes on \(hobby.name.lowercased())",
            durationMinutes: baseDuration,
            date: Date(),
            type: .core
        )

        let gentle = Mission(
            hobbyID: hobby.id,
            hobbyName: hobby.name,
            missionDescription: "Try \(hobby.name.lowercased()) for just 1 minute",
            durationMinutes: max(1, baseDuration - 1),
            date: Date(),
            type: .gentle
        )

        let challenge = Mission(
            hobbyID: hobby.id,
            hobbyName: hobby.name,
            missionDescription: "Deep dive into \(hobby.name.lowercased()) for \(baseDuration + 2) minutes",
            durationMinutes: baseDuration + 2,
            date: Date(),
            type: .challenge
        )

        return (core: core, gentle: gentle, challenge: challenge)
    }

    func shouldGenerateNewMission(existingMissions: [Mission]) -> Bool {
        let today = Calendar.current.startOfDay(for: Date())

        let todaysMission = existingMissions.first { mission in
            Calendar.current.isDate(mission.date, inSameDayAs: today)
        }

        return todaysMission == nil || todaysMission?.isCompleted == true
    }
}
