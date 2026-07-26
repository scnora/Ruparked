//
//  ParkingMapScreen.swift
//  Ruparked
//

import MapKit
import SwiftUI

struct ParkingMapScreen: View {
    let lots: [ParkingLot]
    let selectedPermit: ParkingPermit
    let favoriteCampus: RutgersCampus
    @Binding var selectedLot: ParkingLot?

    @State private var showAllLots = false
    @State private var mapPosition: MapCameraPosition = .region(.rutgersNewBrunswick)

    private var availableLots: [ParkingLot] {
        lots.filter { $0.isAvailable(for: selectedPermit) }
    }

    private var visibleLots: [ParkingLot] {
        lots.filter { showAllLots || $0.isAvailable(for: selectedPermit) }
    }

    private var favoriteCampusLots: [ParkingLot] {
        availableLots.filter { $0.campus == favoriteCampus }
    }

    var body: some View {
        ZStack(alignment: .top) {
            Map(position: $mapPosition) {
                ForEach(visibleLots) { lot in
                    Annotation(lot.name, coordinate: lot.coordinate, anchor: .bottom) {
                        Button {
                            focus(on: lot)
                        } label: {
                            ParkingLotMarker(
                                lot: lot,
                                isAvailable: lot.isAvailable(for: selectedPermit)
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("\(lot.name), \(lot.isAvailable(for: selectedPermit) ? "available" : "not available")")
                    }
                }
            }
            .mapStyle(.standard(elevation: .realistic, pointsOfInterest: .including([.school, .publicTransport])))
            .ignoresSafeArea(edges: .bottom)

            VStack(spacing: 12) {
                PermitSummaryCard(
                    selectedPermit: selectedPermit,
                    favoriteCampus: favoriteCampus,
                    availableLotCount: availableLots.count,
                    favoriteCampusLotCount: favoriteCampusLots.count
                )

                Toggle(isOn: $showAllLots) {
                    Label("Show unavailable lots", systemImage: "square.3.layers.3d")
                }
                .toggleStyle(.switch)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }
            .padding(.horizontal)
            .padding(.top, 12)
        }
        .safeAreaInset(edge: .bottom) {
            NearbyLotsStrip(
                lots: availableLots,
                selectedPermit: selectedPermit,
                selectLot: focus(on:)
            )
        }
    }

    private func focus(on lot: ParkingLot) {
        selectedLot = lot
        mapPosition = .region(lot.focusRegion)
    }
}

private struct PermitSummaryCard: View {
    let selectedPermit: ParkingPermit
    let favoriteCampus: RutgersCampus
    let availableLotCount: Int
    let favoriteCampusLotCount: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Available now")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text("\(availableLotCount) lots")
                        .font(.title2.weight(.bold))
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(favoriteCampus.rawValue)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text("\(favoriteCampusLotCount) nearby")
                        .font(.subheadline.weight(.bold))
                }
            }

            Text(selectedPermit.title)
                .font(.subheadline.weight(.semibold))

            Text(selectedPermit.summary)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .shadow(color: .black.opacity(0.12), radius: 14, y: 8)
    }
}

private struct ParkingLotMarker: View {
    let lot: ParkingLot
    let isAvailable: Bool

    var body: some View {
        VStack(spacing: 4) {
            ZStack {
                Circle()
                    .fill(isAvailable ? Color.green : Color.gray)
                    .frame(width: 38, height: 38)
                    .shadow(color: .black.opacity(0.25), radius: 6, y: 3)

                Image(systemName: lot.hasEVCharging ? "bolt.car.fill" : "car.fill")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.white)
            }

            Text(lot.shortName)
                .font(.caption2.weight(.bold))
                .padding(.horizontal, 6)
                .padding(.vertical, 3)
                .background(.thinMaterial, in: Capsule())
        }
    }
}

private struct NearbyLotsStrip: View {
    let lots: [ParkingLot]
    let selectedPermit: ParkingPermit
    let selectLot: (ParkingLot) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(lots) { lot in
                    Button {
                        selectLot(lot)
                    } label: {
                        LotSummaryCard(lot: lot, selectedPermit: selectedPermit)
                            .frame(width: 255, alignment: .leading)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
        }
        .background(.bar)
    }
}
