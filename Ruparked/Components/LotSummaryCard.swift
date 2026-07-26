//
//  LotSummaryCard.swift
//  Ruparked
//

import SwiftUI

struct LotSummaryCard: View {
    let lot: ParkingLot
    let selectedPermit: ParkingPermit

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(lot.name)
                    .font(.subheadline.weight(.bold))
                    .lineLimit(1)

                Spacer()

                Text(lot.campus.rawValue)
                    .font(.caption2.weight(.semibold))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .background(Color.red.opacity(0.12), in: Capsule())
            }

            HStack(spacing: 12) {
                Label("\(lot.availableSpaces)", systemImage: "car.2.fill")
                Label("\(lot.accessibleSpaces)", systemImage: "figure.roll")
                if lot.hasEVCharging {
                    Label("EV", systemImage: "bolt.fill")
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)

            Text(lot.ruleText(for: selectedPermit))
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .padding(12)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct DetailRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.red)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                Text(value)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}
