//
//  ParkedCarScreen.swift
//  Ruparked
//

import SwiftUI

struct ParkedCarScreen: View {
    let lots: [ParkingLot]
    let selectedPermit: ParkingPermit
    @Binding var parkedLotID: String
    @Binding var reminderLeadMinutes: Int

    @State private var notificationStatus = "No alert scheduled"

    private var parkedLot: ParkingLot? {
        lots.first { $0.id == parkedLotID }
    }

    var body: some View {
        Form {
            Section("Where did you park?") {
                Picker("Current lot", selection: $parkedLotID) {
                    Text("No lot selected").tag("")
                    ForEach(lots) { lot in
                        Text("\(lot.name) - \(lot.campus.rawValue)").tag(lot.id)
                    }
                }

                if let parkedLot {
                    LotSummaryCard(lot: parkedLot, selectedPermit: selectedPermit)
                        .padding(.vertical, 4)
                }
            }

            if let parkedLot {
                Section("Permit Timing") {
                    DetailRow(icon: "clock.badge.exclamationmark.fill", title: "Current rule", value: parkedLot.ruleText(for: selectedPermit))
                    DetailRow(icon: "timer", title: "Estimated expiration", value: expirationText(for: parkedLot))

                    Stepper("Remind \(reminderLeadMinutes) minutes before", value: $reminderLeadMinutes, in: 5...120, step: 5)

                    Button {
                        Task {
                            await scheduleExpirationReminder(for: parkedLot)
                        }
                    } label: {
                        Label("Schedule expiration alert", systemImage: "bell.badge.fill")
                    }
                    .disabled(parkedLot.expirationDate(for: selectedPermit) == nil)
                }

                Section("Lot News") {
                    ForEach(parkedLot.news, id: \.self) { item in
                        Label(item, systemImage: "megaphone.fill")
                    }

                    Button {
                        Task {
                            await scheduleLocationNews(for: parkedLot)
                        }
                    } label: {
                        Label("Notify me about this lot", systemImage: "location.fill")
                    }
                }
            } else {
                Section {
                    ContentUnavailableView(
                        "No Parked Lot",
                        systemImage: "car.fill",
                        description: Text("Choose the lot where you parked to schedule expiration reminders and location-specific updates.")
                    )
                }
            }

            Section("Alert Status") {
                Text(notificationStatus)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func expirationText(for lot: ParkingLot) -> String {
        guard lot.isAvailable(for: selectedPermit) else {
            return "Your selected permit is not listed for this lot."
        }

        guard let expirationDate = lot.expirationDate(for: selectedPermit) else {
            return "No same-day expiration estimated for this permit."
        }

        return expirationDate.formatted(date: .omitted, time: .shortened)
    }

    private func scheduleExpirationReminder(for lot: ParkingLot) async {
        do {
            try await ParkingNotificationScheduler.scheduleExpirationReminder(
                for: lot,
                permit: selectedPermit,
                leadMinutes: reminderLeadMinutes
            )
            notificationStatus = "Expiration alert scheduled for \(lot.name)."
        } catch {
            notificationStatus = "Could not schedule alert: \(error.localizedDescription)"
        }
    }

    private func scheduleLocationNews(for lot: ParkingLot) async {
        do {
            try await ParkingNotificationScheduler.scheduleLocationNews(for: lot)
            notificationStatus = "Location update alert scheduled for \(lot.name)."
        } catch {
            notificationStatus = "Could not schedule alert: \(error.localizedDescription)"
        }
    }
}
