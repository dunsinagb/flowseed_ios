import Foundation
import SwiftData

@Model
final class Streak {
    @Attribute(.unique) var id: UUID
    var currentStreak: Int
    var longestStreak: Int
    var lastCompletionDate: Date?
    var totalMissionsCompleted: Int
    var createdAt: Date

    // Compassionate streak features
    var graceDaysUsedThisWeek: Int
    var freePassesLeftThisMonth: Int
    var lastGraceDayDate: Date?
    var monthlyPassesResetDate: Date
    var hasUsedGraceDayThisWeek: Bool

    @Relationship
    var user: User?

    init(
        id: UUID = UUID(),
        currentStreak: Int = 0,
        longestStreak: Int = 0,
        lastCompletionDate: Date? = nil,
        totalMissionsCompleted: Int = 0,
        createdAt: Date = Date(),
        graceDaysUsedThisWeek: Int = 0,
        freePassesLeftThisMonth: Int = 2,
        lastGraceDayDate: Date? = nil,
        monthlyPassesResetDate: Date = Date(),
        hasUsedGraceDayThisWeek: Bool = false
    ) {
        self.id = id
        self.currentStreak = currentStreak
        self.longestStreak = longestStreak
        self.lastCompletionDate = lastCompletionDate
        self.totalMissionsCompleted = totalMissionsCompleted
        self.createdAt = createdAt
        self.graceDaysUsedThisWeek = graceDaysUsedThisWeek
        self.freePassesLeftThisMonth = freePassesLeftThisMonth
        self.lastGraceDayDate = lastGraceDayDate
        self.monthlyPassesResetDate = monthlyPassesResetDate
        self.hasUsedGraceDayThisWeek = hasUsedGraceDayThisWeek
    }

    func incrementStreak() {
        currentStreak += 1
        totalMissionsCompleted += 1
        lastCompletionDate = Date()

        if currentStreak > longestStreak {
            longestStreak = currentStreak
        }
    }

    func checkAndUpdateStreak() {
        guard let lastDate = lastCompletionDate else {
            return
        }

        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let lastDay = calendar.startOfDay(for: lastDate)

        let daysDifference = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0

        // Reset weekly grace days if new week
        if let graceDate = lastGraceDayDate {
            let weekDifference = calendar.dateComponents([.weekOfYear], from: graceDate, to: today).weekOfYear ?? 0
            if weekDifference >= 1 {
                hasUsedGraceDayThisWeek = false
                graceDaysUsedThisWeek = 0
            }
        }

        // Reset monthly free passes if new month
        let monthDifference = calendar.dateComponents([.month], from: monthlyPassesResetDate, to: today).month ?? 0
        if monthDifference >= 1 {
            freePassesLeftThisMonth = 2
            monthlyPassesResetDate = today
        }

        // Compassionate streak logic
        if daysDifference == 1 {
            // Yesterday was completed, streak continues naturally
            return
        } else if daysDifference == 2 && !hasUsedGraceDayThisWeek {
            // Missed one day, but can use grace day
            hasUsedGraceDayThisWeek = true
            graceDaysUsedThisWeek += 1
            lastGraceDayDate = today
            print("💛 Grace day used! Your streak continues.")
        } else if daysDifference > 1 {
            // Missed too many days, streak pauses
            print("⏸️ Your \(currentStreak)-day streak paused, but your progress is saved!")
            currentStreak = 0
        }
    }

    func useFreePas() -> Bool {
        if freePassesLeftThisMonth > 0 {
            freePassesLeftThisMonth -= 1
            print("💛 Free Pass used! (\(freePassesLeftThisMonth) left this month)")
            return true
        }
        return false
    }

    var compassionateMessage: String {
        guard let lastDate = lastCompletionDate else {
            return "Ready to start your first mission? 🌱"
        }

        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let lastDay = calendar.startOfDay(for: lastDate)
        let daysDifference = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0

        if daysDifference == 0 {
            return "You already bloomed today! ✨"
        } else if daysDifference == 1 {
            return "Ready for today's mission? 🌱"
        } else if daysDifference == 2 && !hasUsedGraceDayThisWeek {
            return "Yesterday slipped by, but that's okay! Grace day activated. 💛"
        } else if daysDifference > 1 && currentStreak == 0 {
            return "Hey, you're back! No pressure, just pick up where you left off. 🌿"
        } else {
            return "Welcome back! Let's grow together. 🌱"
        }
    }

    var streakStatus: StreakStatus {
        checkAndUpdateStreak()

        if currentStreak >= 7 {
            return .fire
        } else if currentStreak >= 3 {
            return .strong
        } else if currentStreak >= 1 {
            return .building
        } else {
            return .none
        }
    }
}

enum StreakStatus {
    case none
    case building
    case strong
    case fire

    var emoji: String {
        switch self {
        case .none:
            return "🌱"
        case .building:
            return "🌿"
        case .strong:
            return "✨"
        case .fire:
            return "🔥"
        }
    }

    var message: String {
        switch self {
        case .none:
            return "Start your journey"
        case .building:
            return "Building momentum!"
        case .strong:
            return "Great progress!"
        case .fire:
            return "On fire!"
        }
    }
}
