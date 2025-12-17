import Foundation
import SwiftUI

@MainActor
@Observable
class SeedEvolutionManager {
    static let shared = SeedEvolutionManager()

    var showEvolutionAnimation = false
    var evolutionMessage = ""

    private init() {}

    func processMissionCompletion(seed: Seed, streak: Streak) -> Bool {
        // Add experience points
        seed.experiencePoints += 1
        seed.lastInteractionDate = Date()

        // Check if seed can evolve
        if seed.canEvolve(), let nextStage = seed.stage.nextStage {
            evolveSeed(seed, to: nextStage)
            return true
        }

        return false
    }

    private func evolveSeed(_ seed: Seed, to newStage: SeedStage) {
        seed.stage = newStage
        evolutionMessage = "🎉 \(seed.name) evolved into a \(newStage.rawValue)!"
        showEvolutionAnimation = true

        // Auto-hide after 3 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.showEvolutionAnimation = false
        }
    }

    func checkStreakMilestone(streak: Streak) -> String? {
        switch streak.currentStreak {
        case 3:
            return "🌟 3-day streak! Your dedication is growing!"
        case 7:
            return "🔥 Week streak! Amazing consistency!"
        case 14:
            return "✨ Two weeks! You're building something beautiful!"
        case 30:
            return "💫 30 days! This is a true transformation!"
        default:
            return nil
        }
    }

    func getEncouragementMessage(stage: SeedStage, streak: Int) -> String {
        if streak > 0 {
            return streakMessages.randomElement() ?? "Keep growing!"
        } else {
            return stageMessages[stage]?.randomElement() ?? "You're doing great!"
        }
    }

    private let streakMessages = [
        "Your consistency is beautiful! 🌸",
        "Every small step matters 🌱",
        "You're building something amazing! ✨",
        "Keep nurturing your growth 🌿",
        "This is how change happens! 💚"
    ]

    private let stageMessages: [SeedStage: [String]] = [
        .seedling: [
            "Every great journey starts small 🌱",
            "Your tiny seed holds infinite potential!",
            "Small beginnings, beautiful growth ahead!"
        ],
        .sprout: [
            "Look at that first leaf! 🌿",
            "You're sprouting beautifully!",
            "Growth is happening!"
        ],
        .sapling: [
            "Getting stronger every day! 🌳",
            "Your dedication is showing!",
            "Watch yourself grow!"
        ],
        .budling: [
            "Something beautiful is forming! 🌺",
            "Your efforts are blooming!",
            "Keep going, a bloom is near!"
        ],
        .bloomie: [
            "You're in full bloom! 🌸",
            "Absolutely beautiful growth!",
            "Look how far you've come!"
        ],
        .flourish: [
            "Fully flourished! You're magnificent! 🌟",
            "This is mastery in motion!",
            "You've grown something truly special!"
        ]
    ]
}
