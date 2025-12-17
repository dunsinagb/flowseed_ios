import Foundation
import SwiftData

@Model
final class Seed {
    @Attribute(.unique) var id: UUID
    var name: String
    var color: SeedColor
    var personality: SeedPersonality
    var stage: SeedStage
    var experiencePoints: Int
    var createdAt: Date
    var lastInteractionDate: Date

    @Relationship
    var user: User?

    init(
        id: UUID = UUID(),
        name: String = "",
        color: SeedColor = .mint,
        personality: SeedPersonality = .cheerful,
        stage: SeedStage = .seedling,
        experiencePoints: Int = 0,
        createdAt: Date = Date(),
        lastInteractionDate: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.color = color
        self.personality = personality
        self.stage = stage
        self.experiencePoints = experiencePoints
        self.createdAt = createdAt
        self.lastInteractionDate = lastInteractionDate
    }

    func canEvolve() -> Bool {
        return experiencePoints >= stage.experienceRequired
    }
}

enum SeedColor: String, Codable, CaseIterable {
    case mint = "Mint"
    case pink = "Pink"
    case lavender = "Lavender"
    case peach = "Peach"
    case sky = "Sky"

    var primaryColor: String {
        switch self {
        case .mint:
            return "#6CCF88"
        case .pink:
            return "#FFB3D9"
        case .lavender:
            return "#C7B8EA"
        case .peach:
            return "#FFD4B8"
        case .sky:
            return "#B8E3FF"
        }
    }

    var gradientColors: [String] {
        switch self {
        case .mint:
            return ["#D9FFF1", "#A8EDC6", "#6CCF88"]
        case .pink:
            return ["#FFE5F1", "#FFD4E5", "#FFB3D9"]
        case .lavender:
            return ["#E8E3F3", "#D9D0EA", "#C7B8EA"]
        case .peach:
            return ["#FFF0E5", "#FFE5D4", "#FFD4B8"]
        case .sky:
            return ["#E5F5FF", "#D4EDFF", "#B8E3FF"]
        }
    }
}

enum SeedPersonality: String, Codable, CaseIterable {
    case cheerful = "Cheerful"
    case calm = "Calm"
    case curious = "Curious"
    case playful = "Playful"

    var description: String {
        switch self {
        case .cheerful:
            return "Always happy and enthusiastic"
        case .calm:
            return "Peaceful and serene"
        case .curious:
            return "Loves to explore and learn"
        case .playful:
            return "Full of energy and fun"
        }
    }

    var emoji: String {
        switch self {
        case .cheerful:
            return "😊"
        case .calm:
            return "😌"
        case .curious:
            return "🤔"
        case .playful:
            return "🥳"
        }
    }
}

enum SeedStage: String, Codable, CaseIterable {
    case seedling = "Seedling"
    case sprout = "Sprout"
    case sapling = "Sapling"
    case budling = "Budling"
    case bloomie = "Bloomie"
    case flourish = "Flourish"

    var experienceRequired: Int {
        switch self {
        case .seedling:
            return 1
        case .sprout:
            return 3
        case .sapling:
            return 7
        case .budling:
            return 14
        case .bloomie:
            return 30
        case .flourish:
            return 60
        }
    }

    var description: String {
        switch self {
        case .seedling:
            return "A tiny seed just beginning"
        case .sprout:
            return "First leaf has appeared!"
        case .sapling:
            return "Growing strong with two leaves"
        case .budling:
            return "A bud is forming"
        case .bloomie:
            return "Beautiful bloom emerging"
        case .flourish:
            return "Fully flourished and magnificent"
        }
    }

    var nextStage: SeedStage? {
        switch self {
        case .seedling:
            return .sprout
        case .sprout:
            return .sapling
        case .sapling:
            return .budling
        case .budling:
            return .bloomie
        case .bloomie:
            return .flourish
        case .flourish:
            return nil
        }
    }
}
