import Foundation
import SwiftData

enum MissionType: String, Codable {
    case core = "Main Mission"
    case gentle = "Gentle Alternative"
    case challenge = "Challenge Mission"
    case surprise = "Bloom Boost"

    var emoji: String {
        switch self {
        case .core: return "🌱"
        case .gentle: return "💛"
        case .challenge: return "⚡"
        case .surprise: return "✨"
        }
    }
}

@Model
final class Mission {
    @Attribute(.unique) var id: UUID
    var hobbyID: UUID
    var hobbyName: String
    var missionDescription: String
    var durationMinutes: Int
    var date: Date
    var isCompleted: Bool
    var completedAt: Date?
    var createdAt: Date
    var type: MissionType
    var difficultyLevel: Int

    init(
        id: UUID = UUID(),
        hobbyID: UUID,
        hobbyName: String,
        missionDescription: String,
        durationMinutes: Int = 2,
        date: Date = Date(),
        isCompleted: Bool = false,
        completedAt: Date? = nil,
        createdAt: Date = Date(),
        type: MissionType = .core,
        difficultyLevel: Int = 1
    ) {
        self.id = id
        self.hobbyID = hobbyID
        self.hobbyName = hobbyName
        self.missionDescription = missionDescription
        self.durationMinutes = durationMinutes
        self.date = date
        self.isCompleted = isCompleted
        self.completedAt = completedAt
        self.createdAt = createdAt
        self.type = type
        self.difficultyLevel = difficultyLevel
    }

    func complete() {
        self.isCompleted = true
        self.completedAt = Date()
    }

    var isToday: Bool {
        Calendar.current.isDateInToday(date)
    }
}

// Legacy MissionTemplate structure - kept for backward compatibility
// Use EnhancedMissionTemplates for new implementations
