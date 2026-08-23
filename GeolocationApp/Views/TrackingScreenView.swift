//
//  TrackingScreenView.swift
//  GeolocationApp
//
//  Created by Ianos Daniel on 23/08/2026.
//


import SwiftUI
import MapKit

struct TrackingScreenView: View {
    @ObservedObject var locationManager: LocationManager

    var body: some View {
        ZStack(alignment: .top) {
            Map {
                if !locationManager.routeCoordinates.isEmpty {
                    MapPolyline(coordinates: locationManager.routeCoordinates)
                        .stroke(.blue, lineWidth: 5)
                }
                if let last = locationManager.routeCoordinates.last {
                    Marker("Position", coordinate: last)
                }
            }
            .edgesIgnoringSafeArea(.bottom)

            // Carte d'informations (Vitesse & Distance)
            HStack {
                VStack {
                    Text("Vitesse").font(.caption).foregroundColor(.gray)
                    Text("\(String(format: "%.1f", locationManager.currentSpeed * 3.6)) km/h")
                        .font(.title2).bold().foregroundColor(.blue)
                }
                Spacer()
                Divider().frame(height: 30)
                Spacer()
                VStack {
                    Text("Distance").font(.caption).foregroundColor(.gray)
                    Text(locationManager.totalDistance > 1000 ?
                         "\(String(format: "%.2f", locationManager.totalDistance / 1000)) km" :
                         "\(Int(locationManager.totalDistance)) m")
                        .font(.title2).bold().foregroundColor(.green)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(radius: 5)
            .padding()

            VStack {
                Spacer()
                Button(action: {
                    if locationManager.isRunningTrack {
                        locationManager.stopTracking()
                    } else {
                        locationManager.startTracking()
                    }
                }) {
                    HStack {
                        Image(systemName: locationManager.isRunningTrack ? "stop.fill" : "play.fill")
                        Text(locationManager.isRunningTrack ? "Arrêter le suivi" : "Démarrer le trajet")
                    }
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(locationManager.isRunningTrack ? Color.red : Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding()
            }
        }
        .navigationTitle("Mode Trajet / Randonnée")
    }
}
