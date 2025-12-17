import Foundation
import SwiftData

@Model
final class User {
    @Attribute(.unique) var id: UUID
    var name: String
    var energyLevel: EnergyLevel
    var preferredTime: Date
    var hasCompletedOnboarding: Bool
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \Seed.user)
    var seed: Seed?

    @Relationship(deleteRule: .cascade)
    var hobbies: [Hobby]

    @Relationship(deleteRule: .cascade)
    var missions: [Mission]

    @Relationship(deleteRule: .cascade, inverse: \Streak.user)
    var streak: Streak?

    init(
        id: UUID = UUID(),
        name: String = "",
        energyLevel: EnergyLevel = .medium,
        preferredTime: Date = Calendar.current.date(bySettingHour: 19, minute: 0, second: 0, of: Date()) ?? Date(),
        hasCompletedOnboarding: Bool = false,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.energyLevel = energyLevel
        self.preferredTime = preferredTime
        self.hasCompletedOnboarding = hasCompletedOnboarding
        self.createdAt = createdAt
        self.hobbies = []
        self.missions = []
    }
}

enum EnergyLevel: String, Codable, CaseIterable {
    case low = "Low Energy"
    case medium = "Medium Energy"
    case high = "High Energy"

    var description: String {
        switch self {
        case .low:
            return "I prefer very tiny steps"
        case .medium:
            return "I can do small actions"
        case .high:
            return "I'm ready for regular tasks"
        }
    }

    var emoji: String {
        switch self {
        case .low:
            return "🌙"
        case .medium:
            return "☀️"
        case .high:
            return "⚡️"
        }
    }
}
