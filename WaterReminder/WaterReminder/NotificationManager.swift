import UserNotifications
import Foundation

class NotificationManager {
    static let shared = NotificationManager()

    func requestPermission(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            DispatchQueue.main.async { completion(granted) }
        }
    }

    func scheduleHourlyReminders(startHour: Int = 8, endHour: Int = 22) {
        cancelAll()
        for hour in startHour...endHour {
            let content = UNMutableNotificationContent()
            content.title = "Drink Water!"
            content.body = "Time for a glass of water. Stay hydrated!"
            content.sound = .default

            var dateComponents = DateComponents()
            dateComponents.hour = hour
            dateComponents.minute = 0

            let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
            let request = UNNotificationRequest(identifier: "water_reminder_\(hour)", content: content, trigger: trigger)
            UNUserNotificationCenter.current().add(request)
        }
    }

    func cancelAll() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
