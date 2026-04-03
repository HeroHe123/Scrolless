import Foundation
import UserNotifications

final class AlarmService {
    static let shared = AlarmService()

    private init() {}

    func requestNotificationPermission() async -> Bool {
        do {
            return try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound, .badge])
        } catch {
            print("Notification permission failed: \(error)")
            return false
        }
    }

    func scheduleAlarm(for wakeDate: Date) async throws {
        let content = UNMutableNotificationContent()
        content.title = "Scrolless Alarm"
        content.body = "Wake up. Future-you asked for this."
        content.sound = .default

        let interval = max(wakeDate.timeIntervalSinceNow, 1)
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: interval, repeats: false)

        let request = UNNotificationRequest(
            identifier: "scrolless.alarm.active",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["scrolless.alarm.active"])
        try await UNUserNotificationCenter.current().add(request)
    }

    func cancelAlarm() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["scrolless.alarm.active"])
    }
}
