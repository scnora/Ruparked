//
//  ParkingLotStore.swift
//  Ruparked
//

import CoreLocation
import Foundation

enum ParkingLotStore {
    static let lots: [ParkingLot] = [
        ParkingLot(
            id: "college-ave-deck",
            name: "College Ave Deck",
            shortName: "Deck",
            campus: .collegeAvenue,
            coordinate: CLLocationCoordinate2D(latitude: 40.50276, longitude: -74.45172),
            totalSpaces: 520,
            availableSpaces: 118,
            accessibleSpaces: 12,
            hasEVCharging: false,
            evDescription: "Not listed",
            hours: "6 AM - midnight for assigned permits",
            allowedPermits: [.collegeAvenueCommuter, .facultyStaff, .visitor],
            flexPermits: [.resident, .buschCommuter, .livingstonCommuter, .cookDouglassCommuter],
            accessWindows: [.daytime, .evening],
            news: ["College Ave event traffic may affect deck entry times."]
        ),
        ParkingLot(
            id: "lot-26",
            name: "Lot 26",
            shortName: "26",
            campus: .collegeAvenue,
            coordinate: CLLocationCoordinate2D(latitude: 40.50119, longitude: -74.44831),
            totalSpaces: 190,
            availableSpaces: 42,
            accessibleSpaces: 6,
            hasEVCharging: false,
            evDescription: "Not listed",
            hours: "6 AM - midnight for assigned permits",
            allowedPermits: [.collegeAvenueCommuter, .visitor, .facultyStaff],
            flexPermits: [.resident],
            accessWindows: [.daytime, .evening],
            news: ["Lot 26 is commonly used for visitor and department one-day permissions."]
        ),
        ParkingLot(
            id: "yellow-lot",
            name: "Yellow Lot",
            shortName: "YL",
            campus: .livingston,
            coordinate: CLLocationCoordinate2D(latitude: 40.52320, longitude: -74.43713),
            totalSpaces: 1440,
            availableSpaces: 384,
            accessibleSpaces: 20,
            hasEVCharging: false,
            evDescription: "Not listed",
            hours: "6 AM - midnight for assigned permits",
            allowedPermits: [.livingstonCommuter, .resident],
            flexPermits: [.collegeAvenueCommuter, .buschCommuter, .cookDouglassCommuter],
            accessWindows: [.daytime, .evening],
            news: ["High-capacity Livingston option; check event restrictions on busy days."]
        ),
        ParkingLot(
            id: "lot-105",
            name: "Lot 105",
            shortName: "105",
            campus: .livingston,
            coordinate: CLLocationCoordinate2D(latitude: 40.52588, longitude: -74.44150),
            totalSpaces: 310,
            availableSpaces: 76,
            accessibleSpaces: 8,
            hasEVCharging: false,
            evDescription: "Not listed",
            hours: "Faculty/staff and resident access by assignment",
            allowedPermits: [.facultyStaff, .resident],
            flexPermits: [],
            accessWindows: [.daytime, .evening, .overnight],
            news: ["Resident access depends on housing assignment."]
        ),
        ParkingLot(
            id: "lot-59",
            name: "Lot 59",
            shortName: "59",
            campus: .busch,
            coordinate: CLLocationCoordinate2D(latitude: 40.52261, longitude: -74.46124),
            totalSpaces: 360,
            availableSpaces: 91,
            accessibleSpaces: 8,
            hasEVCharging: true,
            evDescription: "Level 2 chargers listed on Busch campus",
            hours: "6 AM - midnight for assigned permits",
            allowedPermits: [.buschCommuter, .facultyStaff],
            flexPermits: [.collegeAvenueCommuter, .livingstonCommuter, .cookDouglassCommuter, .resident],
            accessWindows: [.daytime, .evening],
            news: ["EV charging access requires a valid Rutgers permit for this location."]
        ),
        ParkingLot(
            id: "stadium-west",
            name: "Stadium West Lot",
            shortName: "SW",
            campus: .busch,
            coordinate: CLLocationCoordinate2D(latitude: 40.51598, longitude: -74.46642),
            totalSpaces: 980,
            availableSpaces: 241,
            accessibleSpaces: 18,
            hasEVCharging: false,
            evDescription: "Not listed",
            hours: "6 AM - midnight for assigned permits; event restrictions may apply",
            allowedPermits: [.buschCommuter, .resident],
            flexPermits: [.collegeAvenueCommuter, .livingstonCommuter, .cookDouglassCommuter],
            accessWindows: [.daytime, .evening],
            news: ["Stadium events can change entry routes and availability."]
        ),
        ParkingLot(
            id: "lot-89",
            name: "Lot 89 Martin Hall",
            shortName: "89",
            campus: .cookDouglass,
            coordinate: CLLocationCoordinate2D(latitude: 40.48084, longitude: -74.43627),
            totalSpaces: 240,
            availableSpaces: 52,
            accessibleSpaces: 7,
            hasEVCharging: true,
            evDescription: "EV charging listed near Martin Hall",
            hours: "6 AM - midnight for assigned permits",
            allowedPermits: [.cookDouglassCommuter, .facultyStaff],
            flexPermits: [.collegeAvenueCommuter, .buschCommuter, .livingstonCommuter, .resident],
            accessWindows: [.daytime, .evening],
            news: ["EV charging near Martin Hall may have separate usage limits."]
        ),
        ParkingLot(
            id: "lot-98b",
            name: "Lot 98B",
            shortName: "98B",
            campus: .cookDouglass,
            coordinate: CLLocationCoordinate2D(latitude: 40.48447, longitude: -74.43887),
            totalSpaces: 430,
            availableSpaces: 107,
            accessibleSpaces: 10,
            hasEVCharging: false,
            evDescription: "Not listed",
            hours: "6 AM - midnight for assigned permits",
            allowedPermits: [.cookDouglassCommuter, .resident],
            flexPermits: [.collegeAvenueCommuter, .buschCommuter, .livingstonCommuter],
            accessWindows: [.daytime, .evening],
            news: ["Cook/Douglass commuter access is prioritized here."]
        )
    ]
}
