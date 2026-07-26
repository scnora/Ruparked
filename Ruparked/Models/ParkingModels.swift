//
//  ParkingModels.swift
//  Ruparked
//

import CoreLocation
import Foundation
import MapKit

enum ParkingPermit: String, CaseIterable, Identifiable {
    case collegeAvenueCommuter
    case buschCommuter
    case livingstonCommuter
    case cookDouglassCommuter
    case resident
    case facultyStaff
    case visitor

    var id: String { rawValue }

    var title: String {
        switch self {
        case .collegeAvenueCommuter: "College Ave Commuter"
        case .buschCommuter: "Busch Commuter"
        case .livingstonCommuter: "Livingston Commuter"
        case .cookDouglassCommuter: "Cook/Douglass Commuter"
        case .resident: "Resident Student"
        case .facultyStaff: "Faculty/Staff"
        case .visitor: "Visitor"
        }
    }

    var summary: String {
        switch self {
        case .collegeAvenueCommuter, .buschCommuter, .livingstonCommuter, .cookDouglassCommuter:
            "Primary campus student lots are emphasized, with evening flex options included where listed."
        case .resident:
            "Resident lots are available around assigned housing, with evening student lot flexibility shown."
        case .facultyStaff:
            "Common faculty/staff lots and decks are emphasized."
        case .visitor:
            "Visitor and department one-day parking options are shown."
        }
    }
}

enum RutgersCampus: String, CaseIterable, Identifiable {
    case collegeAvenue = "College Ave"
    case busch = "Busch"
    case livingston = "Livingston"
    case cookDouglass = "Cook/Douglass"

    var id: String { rawValue }
}

enum LotAccessWindow: String, CaseIterable, Identifiable {
    case daytime = "Daytime"
    case evening = "Evening"
    case overnight = "Overnight"

    var id: String { rawValue }
}

enum LotTimeFilter: String, CaseIterable, Identifiable {
    case any = "Any time"
    case availableNow = "Available now"
    case daytime = "Daytime"
    case evening = "Evening"
    case overnight = "Overnight"

    var id: String { rawValue }
}

struct ParkingLot: Identifiable {
    let id: String
    let name: String
    let shortName: String
    let campus: RutgersCampus
    let coordinate: CLLocationCoordinate2D
    let totalSpaces: Int
    let availableSpaces: Int
    let accessibleSpaces: Int
    let hasEVCharging: Bool
    let evDescription: String
    let hours: String
    let allowedPermits: Set<ParkingPermit>
    let flexPermits: Set<ParkingPermit>
    let accessWindows: Set<LotAccessWindow>
    let news: [String]

    var hasAccessibleParking: Bool {
        accessibleSpaces > 0
    }

    var focusRegion: MKCoordinateRegion {
        MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.008, longitudeDelta: 0.008)
        )
    }

    func isAvailable(for permit: ParkingPermit) -> Bool {
        allowedPermits.contains(permit) || flexPermits.contains(permit)
    }

    func hasPrimaryAccess(for permit: ParkingPermit) -> Bool {
        allowedPermits.contains(permit)
    }

    func ruleText(for permit: ParkingPermit) -> String {
        if allowedPermits.contains(permit) {
            return hours
        }

        if flexPermits.contains(permit) {
            return "Flex access after 5 PM on weekdays where permitted."
        }

        return "Not available for \(permit.title)."
    }

    func matches(timeFilter: LotTimeFilter, permit: ParkingPermit, now: Date = .now) -> Bool {
        switch timeFilter {
        case .any:
            return true
        case .availableNow:
            return isAvailableNow(for: permit, now: now)
        case .daytime:
            return accessWindows.contains(.daytime)
        case .evening:
            return accessWindows.contains(.evening)
        case .overnight:
            return accessWindows.contains(.overnight)
        }
    }

    func isAvailableNow(for permit: ParkingPermit, now: Date = .now) -> Bool {
        guard isAvailable(for: permit) else { return false }

        let hour = Calendar.current.component(.hour, from: now)
        if allowedPermits.contains(permit) {
            return accessWindows.contains(.overnight) || (6..<24).contains(hour)
        }

        if flexPermits.contains(permit) {
            return (17..<24).contains(hour)
        }

        return false
    }

    func expirationDate(for permit: ParkingPermit, now: Date = .now) -> Date? {
        guard isAvailable(for: permit) else { return nil }
        if allowedPermits.contains(permit), accessWindows.contains(.overnight) {
            return nil
        }

        return Calendar.current.nextDate(
            after: now,
            matching: DateComponents(hour: 23, minute: 45),
            matchingPolicy: .nextTime
        )
    }
}

extension ParkingLot: Equatable {
    static func == (lhs: ParkingLot, rhs: ParkingLot) -> Bool {
        lhs.id == rhs.id
    }
}

extension MKCoordinateRegion {
    static let rutgersNewBrunswick = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 40.50546, longitude: -74.44749),
        span: MKCoordinateSpan(latitudeDelta: 0.065, longitudeDelta: 0.065)
    )
}
