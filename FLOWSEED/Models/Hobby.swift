import Foundation
import SwiftData

@Model
final class Hobby {
    @Attribute(.unique) var id: UUID
    var name: String
    var category: HobbyCategory
    var isSelected: Bool
    var iconName: String
    var completedCount: Int
    var createdAt: Date
    var isCustom: Bool
    var userWhy: String?
    var skillLevel: SkillLevel
    var energyRequired: EnergyLevel
    var currentStreak: Int
    var isFavorite: Bool

    init(
        id: UUID = UUID(),
        name: String,
        category: HobbyCategory,
        isSelected: Bool = false,
        iconName: String = "star.fill",
        completedCount: Int = 0,
        createdAt: Date = Date(),
        isCustom: Bool = false,
        userWhy: String? = nil,
        skillLevel: SkillLevel = .beginner,
        energyRequired: EnergyLevel = .medium,
        currentStreak: Int = 0,
        isFavorite: Bool = false
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.isSelected = isSelected
        self.iconName = iconName
        self.completedCount = completedCount
        self.createdAt = createdAt
        self.isCustom = isCustom
        self.userWhy = userWhy
        self.skillLevel = skillLevel
        self.energyRequired = energyRequired
        self.currentStreak = currentStreak
        self.isFavorite = isFavorite
    }
}

enum SkillLevel: String, Codable, CaseIterable {
    case beginner = "Beginner"
    case growing = "Growing"
    case comfortable = "Comfortable"
    case advanced = "Advanced"

    var experienceNeeded: Int {
        switch self {
        case .beginner: return 10
        case .growing: return 25
        case .comfortable: return 50
        case .advanced: return 100
        }
    }
}

enum HobbyCategory: String, Codable, CaseIterable {
    case creative = "Creative"
    case physical = "Physical"
    case learning = "Learning"
    case mindful = "Mindful"
    case social = "Social"

    var color: String {
        switch self {
        case .creative:
            return "#FFB3D9"
        case .physical:
            return "#6CCF88"
        case .learning:
            return "#B8E3FF"
        case .mindful:
            return "#C7B8EA"
        case .social:
            return "#FFD4B8"
        }
    }

    var emoji: String {
        switch self {
        case .creative:
            return "🎨"
        case .physical:
            return "🏃"
        case .learning:
            return "📚"
        case .mindful:
            return "🧘"
        case .social:
            return "💬"
        }
    }
}

// Pre-defined hobbies for users to choose from
struct PredefinedHobbies {
    static let all: [PredefinedHobby] = [
        // Creative
        PredefinedHobby(name: "Drawing", category: .creative, icon: "pencil.and.outline"),
        PredefinedHobby(name: "Writing", category: .creative, icon: "square.and.pencil"),
        PredefinedHobby(name: "Photography", category: .creative, icon: "camera.fill"),
        PredefinedHobby(name: "Music", category: .creative, icon: "music.note"),
        PredefinedHobby(name: "Crafting", category: .creative, icon: "scissors"),

        // Physical
        PredefinedHobby(name: "Yoga", category: .physical, icon: "figure.yoga"),
        PredefinedHobby(name: "Walking", category: .physical, icon: "figure.walk"),
        PredefinedHobby(name: "Dancing", category: .physical, icon: "figure.dance"),
        PredefinedHobby(name: "Stretching", category: .physical, icon: "figure.flexibility"),

        // Learning
        PredefinedHobby(name: "Reading", category: .learning, icon: "book.fill"),
        PredefinedHobby(name: "Language Learning", category: .learning, icon: "character.book.closed"),
        PredefinedHobby(name: "Podcasts", category: .learning, icon: "mic.fill"),
        PredefinedHobby(name: "Journaling", category: .learning, icon: "book.closed.fill"),

        // Mindful
        PredefinedHobby(name: "Meditation", category: .mindful, icon: "sparkles"),
        PredefinedHobby(name: "Breathing", category: .mindful, icon: "wind"),
        PredefinedHobby(name: "Gratitude", category: .mindful, icon: "heart.fill"),

        // Social
        PredefinedHobby(name: "Calling Friends", category: .social, icon: "phone.fill"),
        PredefinedHobby(name: "Messaging", category: .social, icon: "message.fill"),
        PredefinedHobby(name: "Playing Games", category: .social, icon: "gamecontroller.fill")
    ]
}

struct PredefinedHobby {
    let name: String
    let category: HobbyCategory
    let icon: String
}
