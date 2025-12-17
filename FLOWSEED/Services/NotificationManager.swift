import Foundation
import UserNotifications
import SwiftUI

@MainActor
@Observable
class NotificationManager {
    static let shared = NotificationManager()

    var isAuthorized = false

    private init() {
        checkAuthorizationStatus()
    }

    func requestAuthorization() async -> Bool {
        do {
            let granted = try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound, .badge])
            await MainActor.run {
                self.isAuthorized = granted
            }
            return granted
        } catch {
            print("Error requesting notification authorization: \(error)")
            return false
        }
    }

    func checkAuthorizationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                self.isAuthorized = settings.authorizationStatus == .authorized
            }
        }
    }

    func scheduleDailyMissionNotification(at time: Date) {
        // Cancel existing notifications
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: ["daily_mission"]
        )

        guard isAuthorized else { return }

        let content = UNMutableNotificationContent()
        content.title = "🌱 Sproutie is waiting!"
        content.body = "Your tiny mission is ready. Let's grow together today!"
        content.sound = .default

        // Extract hour and minute from the date
        let components = Calendar.current.dateComponents([.hour, .minute], from: time)

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: components,
            repeats: true
        )

        let request = UNNotificationRequest(
            identifier: "daily_mission",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling notification: \(error)")
            }
        }
    }

    func scheduleStreakReminder() {
        // Cancel existing streak reminders
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: ["streak_reminder"]
        )

        guard isAuthorized else { return }

        let content = UNMutableNotificationContent()
        content.title = "🔥 Keep your streak alive!"
        content.body = "Don't forget to complete your mission today."
        content.sound = .default

        // Schedule for 8 PM
        var components = DateComponents()
        components.hour = 20
        components.minute = 0

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: components,
            repeats: true
        )

        let request = UNNotificationRequest(
            identifier: "streak_reminder",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling streak reminder: \(error)")
            }
        }
    }

    func sendMissionCompleteNotification() {
        guard isAuthorized else { return }

        let content = UNMutableNotificationContent()
        content.title = "✨ Mission Complete!"
        content.body = "Sproutie is so proud of you! 🌱"
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: 1,
            repeats: false
        )

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }

    func cancelAllNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }

    func updateDailyNotificationTime(to time: Date) {
        scheduleDailyMissionNotification(at: time)
    }
}
