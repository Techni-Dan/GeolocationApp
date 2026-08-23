//
//  HomeScreenView.swift
//  GeolocationApp
//
//  Created by Ianos Daniel on 23/08/2026.
//

import SwiftUI

struct HomeScreenView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var currentLocation: LocationInfo?
    @State private var history: [LocationInfo] = []
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Button(action: capture) {
                    HStack {
                        Image(systemName: "location.fill")
                        Text(isLoading ? "Recherche GPS..." : "Capturer ma position")
                            .bold()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(isLoading)

                if let info = currentLocation {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 12) {
                            MapView(latitude: info.latitude, longitude: info.longitude)
                                .frame(height: 180)

                            Text("Dernier relevé capturé :")
                                .font(.headline)
                                .foregroundColor(.blue)

                            Divider()

                            if let addr = info.address {
                                InfoRow(label: "Adresse", value: addr)
                                Divider()
                            }

                            InfoRow(label: "Date / Heure", value: info.timestamp)
                            InfoRow(label: "Latitude", value: "\(info.latitude)")
                            InfoRow(label: "Longitude", value: "\(info.longitude)")
                            InfoRow(label: "Précision", value: "\(String(format: "%.1f", info.accuracy)) m")
                            InfoRow(label: "Appareil", value: info.deviceModel)
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                    }
                } else {
                    Spacer()
                    Text("Cliquez sur le bouton ci-dessus pour capturer votre position.")
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                    Spacer()
                }
            }
            .padding()
            .navigationTitle("Géolocalisation")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: TrackingScreenView(locationManager: locationManager)) {
                        Image(systemName: "figure.walk")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: HistoryScreenView(history: $history, onSave: saveHistory)) {
                        Image(systemName: "clock.arrow.circlepath")
                    }
                }
            }
            .onAppear(perform: loadHistory)
        }
    }

    private func capture() {
        isLoading = true
        locationManager.captureCurrentLocation { info in
            DispatchQueue.main.async {
                self.isLoading = false
                if let info = info {
                    self.currentLocation = info
                    self.history.insert(info, at: 0)
                    self.saveHistory()
                }
            }
        }
    }

    // Gestion du stockage local
    private func getFileURL() -> URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0].appendingPathComponent("history.json")
    }

    private func saveHistory() {
        if let data = try? JSONEncoder().encode(history) {
            try? data.write(to: getFileURL())
        }
    }

    private func loadHistory() {
        if let data = try? Data(contentsOf: getFileURL()),
           let savedHistory = try? JSONDecoder().decode([LocationInfo].self, from: data) {
            self.history = savedHistory
        }
    }
}

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label).foregroundColor(.gray)
            Spacer()
            Text(value).bold().multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
    }
}
