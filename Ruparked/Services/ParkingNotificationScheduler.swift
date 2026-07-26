//
//  ParkingNotificationScheduler.swift
//  Ruparked
//

import Foundation
import UserNotifications

enum ParkingNotificationScheduler {
    static func scheduleExpirationReminder(for lot: ParkingLot, permit: ParkingPermit, leadMinutes: Int) async throws {
        let center = UNUserNotificationCenter.current()
        let granted = try await center.requestAuthorization(options: [.alert, .badge, .sound])
        guard granted else { return }

        center.removePendingNotificationRequests(withIdentifiers: ["parking-expiration"])
        guard let expirationDate = lot.expirationDate(for: permit) else { return }

        let triggerDate = Calendar.current.date(byAdding: .minute, value: -leadMinutes, to: expirationDate) ?? expirationDate
        let interval = max(triggerDate.timeIntervalSinceNow, 60)

        let content = UNMutableNotificationContent()
        content.title = "Parking expires soon"
        content.body = "Your \(permit.title) access at \(lot.name) expires soon. Move your car or verify current Rutgers DOTS rules."
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: interval, repeats: false)
        let request = UNNotificationRequest(identifier: "parking-expiration", content: content, trigger: trigger)
        try await center.add(request)
    }

    static func scheduleLocationNews(for lot: ParkingLot) async throws {
        let center = UNUserNotificationCenter.current()
        let granted = try await center.requestAuthorization(options: [.alert, .badge, .sound])
        guard granted else { return }

        center.removePendingNotificationRequests(withIdentifiers: ["parking-news"])

        let content = UNMutableNotificationContent()
        content.title = "\(lot.name) update"
        content.body = lot.news.first ?? "Check Rutgers DOTS for location-specific parking updates before leaving your car."
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 60, repeats: false)
        let request = UNNotificationRequest(identifier: "parking-news", content: content, trigger: trigger)
        try await center.add(request)
    }
}
