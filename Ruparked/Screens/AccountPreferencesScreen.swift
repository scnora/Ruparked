//
//  AccountPreferencesScreen.swift
//  Ruparked
//

import SwiftUI

struct AccountPreferencesScreen: View {
    @Binding var selectedPermitRawValue: String
    @Binding var favoriteCampusRawValue: String

    private var selectedPermit: ParkingPermit {
        ParkingPermit(rawValue: selectedPermitRawValue) ?? .collegeAvenueCommuter
    }

    var body: some View {
        Form {
            Section("Parking Profile") {
                Picker("Permit", selection: $selectedPermitRawValue) {
                    ForEach(ParkingPermit.allCases) { permit in
                        Text(permit.title).tag(permit.rawValue)
                    }
                }

                Picker("Favorite campus", selection: $favoriteCampusRawValue) {
                    ForEach(RutgersCampus.allCases) { campus in
                        Text(campus.rawValue).tag(campus.rawValue)
                    }
                }
            }

            Section("How Ruparked Uses This") {
                DetailRow(icon: "parkingsign.circle.fill", title: "Permit", value: selectedPermit.summary)
                DetailRow(icon: "star.fill", title: "Favorite campus", value: "The map highlights how many currently eligible lots are on this campus.")
                DetailRow(icon: "bell.badge.fill", title: "Parked car alerts", value: "The Parked page uses your permit to estimate when a selected lot may expire.")
            }

            Section {
                Text("Future account work can add sign in, saved vehicles, license plates, and verified Rutgers permit data. For now these preferences are stored on this device.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
