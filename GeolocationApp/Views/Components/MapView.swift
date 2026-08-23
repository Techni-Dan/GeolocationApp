//
//  MapView.swift
//  GeolocationApp
//
//  Created by Ianos Daniel on 23/08/2026.
//


import SwiftUI
import MapKit

struct MapView: View {
    let latitude: Double
    let longitude: Double
    
    @State private var position: MapCameraPosition
    
    init(latitude: Double, longitude: Double) {
        self.latitude = latitude
        self.longitude = longitude
        _position = State(initialValue: .region(MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )))
    }
    
    var body: some View {
        Map(position: $position) {
            Marker("Ma Position", coordinate: CLLocationCoordinate2D(latitude: latitude, longitude: longitude))
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
