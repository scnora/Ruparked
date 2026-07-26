//
//  AppHeader.swift
//  Ruparked
//

import SwiftUI

enum AppPage: String, CaseIterable, Identifiable {
    case map = "Map"
    case lots = "Lots"
    case parked = "Parked"
    case account = "Account"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .map: "map.fill"
        case .lots: "list.bullet.rectangle.fill"
        case .parked: "car.fill"
        case .account: "person.crop.circle.fill"
        }
    }
}

struct AppHeader: View {
    @Binding var selectedPage: AppPage

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Image(systemName: "parkingsign.circle.fill")
                    .font(.system(size: 34))
                    .foregroundStyle(.red)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Ruparked")
                        .font(.title2.weight(.bold))
                    Text("Rutgers New Brunswick parking")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }

            HStack(spacing: 8) {
                ForEach(AppPage.allCases) { page in
                    Button {
                        selectedPage = page
                    } label: {
                        Label(page.rawValue, systemImage: page.icon)
                            .labelStyle(.iconOnly)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .frame(height: 38)
                            .foregroundStyle(selectedPage == page ? .white : .primary)
                            .background(
                                selectedPage == page ? Color.red : Color(.secondarySystemBackground),
                                in: RoundedRectangle(cornerRadius: 8, style: .continuous)
                            )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(page.rawValue)
                }
            }
        }
        .padding(.horizontal)
        .padding(.top, 12)
        .padding(.bottom, 10)
        .background(.bar)
    }
}
