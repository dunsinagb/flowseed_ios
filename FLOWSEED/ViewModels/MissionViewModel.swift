import Foundation
import SwiftUI
import SwiftData

@MainActor
@Observable
class MissionViewModel {
    var currentMission: Mission?
    var isTimerRunning = false
    var timeRemaining: TimeInterval = 0
    var showCompletionAnimation = false

    private var timer: Timer?
    private var totalDuration: TimeInterval = 0

    var progress: Double {
        guard totalDuration > 0 else { return 0 }
        return 1.0 - (timeRemaining / totalDuration)
    }

    var timeRemainingFormatted: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    func loadTodaysMission(from missions: [Mission]) {
        let today = Calendar.current.startOfDay(for: Date())
        currentMission = missions.first { mission in
            Calendar.current.isDate(mission.date, inSameDayAs: today) && !mission.isCompleted
        }
    }

    func startTimer(duration: Int) {
        totalDuration = TimeInterval(duration * 60)
        timeRemaining = totalDuration
        isTimerRunning = true

        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }

            Task { @MainActor in
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.stopTimer()
                    self.triggerCompletion()
                }
            }
        }
    }

    func stopTimer() {
        timer?.invalidate()
        timer = nil
        isTimerRunning = false
    }

    func skipTimer() {
        stopTimer()
        triggerCompletion()
    }

    private func triggerCompletion() {
        showCompletionAnimation = true
    }

    func completeMission(
        mission: Mission,
        user: User,
        modelContext: ModelContext
    ) {
        // Mark mission as complete
        mission.complete()

        // Update hobby completion count
        if let hobby = user.hobbies.first(where: { $0.id == mission.hobbyID }) {
            hobby.completedCount += 1
        }

        // Update streak
        if let streak = user.streak {
            streak.incrementStreak()
        }

        // Check for seed evolution
        if let seed = user.seed {
            let didEvolve = SeedEvolutionManager.shared.processMissionCompletion(
                seed: seed,
                streak: user.streak ?? Streak()
            )

            if didEvolve {
                print("🌱 Seed evolved to \(seed.stage.rawValue)")
            }
        }

        // Save changes
        do {
            try modelContext.save()
            print("✅ Mission completed and saved")
        } catch {
            print("❌ Error saving mission completion: \(error)")
        }

        // Send completion notification
        NotificationManager.shared.sendMissionCompleteNotification()
    }

    func resetForNewDay() {
        currentMission = nil
        timeRemaining = 0
        isTimerRunning = false
        showCompletionAnimation = false
    }
}
