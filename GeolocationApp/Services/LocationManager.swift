import Foundation
import CoreLocation
import UIKit
import Combine // Requis pour @Published et ObservableObject

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    
    @Published var lastLocation: CLLocation?
    @Published var currentAddress: String?
    @Published var isRunningTrack: Bool = false
    @Published var routeCoordinates: [CLLocationCoordinate2D] = []
    @Published var totalDistance: Double = 0.0 // en mètres
    @Published var currentSpeed: Double = 0.0   // en m/s
    
    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.requestWhenInUseAuthorization()
    }
    
    func captureCurrentLocation(completion: @escaping (LocationInfo?) -> Void) {
        manager.requestLocation()
        
        guard let loc = manager.location else {
            completion(nil)
            return
        }
        
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(loc) { placemarks, error in
            var addrStr: String? = nil
            if let p = placemarks?.first {
                addrStr = [p.name, p.thoroughfare, p.locality, p.postalCode, p.country]
                    .compactMap { $0 }
                    .joined(separator: ", ")
            }
            
            let info = LocationInfo(
                latitude: loc.coordinate.latitude,
                longitude: loc.coordinate.longitude,
                accuracy: loc.horizontalAccuracy,
                timestamp: DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .medium),
                deviceModel: UIDevice.current.model,
                osVersion: "iOS \(UIDevice.current.systemVersion)",
                address: addrStr
            )
            completion(info)
        }
    }
    
    func startTracking() {
        routeCoordinates.removeAll()
        totalDistance = 0.0
        isRunningTrack = true
        manager.startUpdatingLocation()
    }
    
    func stopTracking() {
        isRunningTrack = false
        manager.stopUpdatingLocation()
        currentSpeed = 0.0
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let newLocation = locations.last else { return }
        lastLocation = newLocation
        
        if isRunningTrack {
            if let lastCoord = routeCoordinates.last {
                let lastLoc = CLLocation(latitude: lastCoord.latitude, longitude: lastCoord.longitude)
                totalDistance += newLocation.distance(from: lastLoc)
            }
            routeCoordinates.append(newLocation.coordinate)
            currentSpeed = max(0, newLocation.speed)
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Erreur GPS Native : \(error.localizedDescription)")
    }
}
