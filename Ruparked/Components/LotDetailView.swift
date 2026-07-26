//
//  LotDetailView.swift
//  Ruparked
//

import SwiftUI

struct LotDetailView: View {
    let lot: ParkingLot
    let selectedPermit: ParkingPermit
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(lot.name)
                            .font(.title2.weight(.bold))
                        Text(lot.campus.rawValue)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.red)
                        Text(lot.ruleText(for: selectedPermit))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                }

                Section("Lot Details") {
                    DetailRow(icon: "car.2.fill", title: "Available spaces", value: "\(lot.availableSpaces) of \(lot.totalSpaces)")
                    DetailRow(icon: "figure.roll", title: "Accessible spaces", value: "\(lot.accessibleSpaces)")
                    DetailRow(icon: "bolt.car.fill", title: "EV charging", value: lot.hasEVCharging ? lot.evDescription : "Not listed")
                    DetailRow(icon: "clock.fill", title: "Permit hours", value: lot.hours)
                }

                Section("Permit Access") {
                    DetailRow(icon: "checkmark.seal.fill", title: "Primary permits", value: lot.allowedPermits.map(\.title).sorted().joined(separator: ", "))
                    DetailRow(icon: "moon.stars.fill", title: "Flex permits", value: lot.flexPermits.isEmpty ? "None listed" : lot.flexPermits.map(\.title).sorted().joined(separator: ", "))
                }

                Section("Directions") {
                    Button {
                        DirectionsProvider.openAppleMaps(to: lot)
                    } label: {
                        Label("Open in Apple Maps", systemImage: "map.fill")
                    }

                    Button {
                        DirectionsProvider.openGoogleMaps(to: lot)
                    } label: {
                        Label("Open in Google Maps", systemImage: "location.fill")
                    }
                }

                Section("Location Updates") {
                    ForEach(lot.news, id: \.self) { item in
                        Label(item, systemImage: "megaphone.fill")
                    }
                }

                Section {
                    Text("Prototype data. Rutgers permit rules, lot assignments, and charging access can change; verify with Rutgers DOTS before parking.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Lot Info")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
