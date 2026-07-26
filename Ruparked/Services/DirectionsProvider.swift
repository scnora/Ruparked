//
//  DirectionsProvider.swift
//  Ruparked
//

import CoreLocation
import MapKit
import SwiftUI

enum DirectionsProvider {
    static func openAppleMaps(to lot: ParkingLot) {
        let location = CLLocation(latitude: lot.coordinate.latitude, longitude: lot.coordinate.longitude)
        let mapItem = MKMapItem(location: location, address: nil)
        mapItem.name = lot.name
        mapItem.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving])
    }

    static func openGoogleMaps(to lot: ParkingLot) {
        let urlString = "https://www.google.com/maps/dir/?api=1&destination=\(lot.coordinate.latitude),\(lot.coordinate.longitude)&travelmode=driving"
        guard let url = URL(string: urlString) else { return }
        UIApplication.shared.open(url)
    }
}
