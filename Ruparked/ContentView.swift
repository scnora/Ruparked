//
//  ContentView.swift
//  Ruparked
//
//  Created by Sarai Ojeda on 7/26/26.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("selectedPermit") private var selectedPermitRawValue = ParkingPermit.collegeAvenueCommuter.rawValue
    @AppStorage("favoriteCampus") private var favoriteCampusRawValue = RutgersCampus.collegeAvenue.rawValue
    @AppStorage("parkedLotID") private var parkedLotID = ""
    @AppStorage("reminderLeadMinutes") private var reminderLeadMinutes = 30

    @State private var selectedPage = AppPage.map
    @State private var selectedLot: ParkingLot?

    private let lots = ParkingLotStore.lots

    private var selectedPermit: ParkingPermit {
        ParkingPermit(rawValue: selectedPermitRawValue) ?? .collegeAvenueCommuter
    }

    private var favoriteCampus: RutgersCampus {
        RutgersCampus(rawValue: favoriteCampusRawValue) ?? .collegeAvenue
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                AppHeader(selectedPage: $selectedPage)

                pageContent
            }
            .navigationBarHidden(true)
            .sheet(item: $selectedLot) { lot in
                LotDetailView(lot: lot, selectedPermit: selectedPermit)
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
        }
    }

    @ViewBuilder
    private var pageContent: some View {
        switch selectedPage {
        case .map:
            ParkingMapScreen(
                lots: lots,
                selectedPermit: selectedPermit,
                favoriteCampus: favoriteCampus,
                selectedLot: $selectedLot
            )
        case .lots:
            LotListScreen(
                lots: lots,
                selectedPermit: selectedPermit,
                selectedLot: $selectedLot
            )
        case .parked:
            ParkedCarScreen(
                lots: lots,
                selectedPermit: selectedPermit,
                parkedLotID: $parkedLotID,
                reminderLeadMinutes: $reminderLeadMinutes
            )
        case .account:
            AccountPreferencesScreen(
                selectedPermitRawValue: $selectedPermitRawValue,
                favoriteCampusRawValue: $favoriteCampusRawValue
            )
        }
    }
}

#Preview {
    ContentView()
}
