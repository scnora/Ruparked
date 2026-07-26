//
//  LotListScreen.swift
//  Ruparked
//

import SwiftUI

struct LotListScreen: View {
    let lots: [ParkingLot]
    let selectedPermit: ParkingPermit
    @Binding var selectedLot: ParkingLot?

    @State private var searchText = ""
    @State private var campusFilter = "All"
    @State private var accessFilter = LotAccessFilter.eligible
    @State private var timeFilter = LotTimeFilter.any
    @State private var requiresAccessibleParking = false
    @State private var requiresEVCharging = false

    private var filteredLots: [ParkingLot] {
        lots.filter { lot in
            let matchesSearch = searchText.isEmpty || lot.name.localizedCaseInsensitiveContains(searchText) || lot.shortName.localizedCaseInsensitiveContains(searchText)
            let matchesCampus = campusFilter == "All" || lot.campus.rawValue == campusFilter
            let matchesAccess = accessFilter.matches(lot: lot, permit: selectedPermit)
            let matchesAccessible = !requiresAccessibleParking || lot.hasAccessibleParking
            let matchesEV = !requiresEVCharging || lot.hasEVCharging
            let matchesTime = lot.matches(timeFilter: timeFilter, permit: selectedPermit)
            return matchesSearch && matchesCampus && matchesAccess && matchesAccessible && matchesEV && matchesTime
        }
        .sorted { lhs, rhs in
            if lhs.isAvailable(for: selectedPermit) != rhs.isAvailable(for: selectedPermit) {
                return lhs.isAvailable(for: selectedPermit)
            }
            return lhs.name < rhs.name
        }
    }

    var body: some View {
        List {
            Section {
                VStack(spacing: 10) {
                    TextField("Search lots", text: $searchText)
                        .textInputAutocapitalization(.words)
                        .padding(10)
                        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 8, style: .continuous))

                    Picker("Campus", selection: $campusFilter) {
                        Text("All campuses").tag("All")
                        ForEach(RutgersCampus.allCases) { campus in
                            Text(campus.rawValue).tag(campus.rawValue)
                        }
                    }
                    .pickerStyle(.menu)

                    Picker("Permit", selection: $accessFilter) {
                        ForEach(LotAccessFilter.allCases) { filter in
                            Text(filter.rawValue).tag(filter)
                        }
                    }
                    .pickerStyle(.segmented)

                    Picker("Time", selection: $timeFilter) {
                        ForEach(LotTimeFilter.allCases) { filter in
                            Text(filter.rawValue).tag(filter)
                        }
                    }
                    .pickerStyle(.menu)

                    Toggle("Accessible spots", isOn: $requiresAccessibleParking)
                    Toggle("EV charging", isOn: $requiresEVCharging)
                }
                .padding(.vertical, 4)
            }

            Section("\(filteredLots.count) Lots") {
                ForEach(filteredLots) { lot in
                    Button {
                        selectedLot = lot
                    } label: {
                        VStack(alignment: .leading, spacing: 10) {
                            LotSummaryCard(lot: lot, selectedPermit: selectedPermit)

                            HStack(spacing: 8) {
                                StatusPill(
                                    text: lot.isAvailable(for: selectedPermit) ? "Allowed" : "Not allowed",
                                    systemImage: lot.isAvailable(for: selectedPermit) ? "checkmark.circle.fill" : "xmark.circle.fill",
                                    color: lot.isAvailable(for: selectedPermit) ? .green : .gray
                                )

                                if lot.hasPrimaryAccess(for: selectedPermit) {
                                    StatusPill(text: "Primary", systemImage: "seal.fill", color: .blue)
                                } else if lot.isAvailable(for: selectedPermit) {
                                    StatusPill(text: "Flex", systemImage: "moon.stars.fill", color: .purple)
                                }
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

private enum LotAccessFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case eligible = "Allowed"
    case primary = "Primary"

    var id: String { rawValue }

    func matches(lot: ParkingLot, permit: ParkingPermit) -> Bool {
        switch self {
        case .all:
            return true
        case .eligible:
            return lot.isAvailable(for: permit)
        case .primary:
            return lot.hasPrimaryAccess(for: permit)
        }
    }
}

private struct StatusPill: View {
    let text: String
    let systemImage: String
    let color: Color

    var body: some View {
        Label(text, systemImage: systemImage)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 8)
            .padding(.vertical, 5)
            .foregroundStyle(color)
            .background(color.opacity(0.12), in: Capsule())
    }
}
