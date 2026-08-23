//
//  LocationInfo.swift
//  GeolocationApp
//
//  Created by Ianos Daniel on 23/08/2026.
//

import Foundation

struct LocationInfo: Identifiable, Codable {
    var id: UUID = UUID()
    let latitude: Double
    let longitude: Double
    let accuracy: Double
    let timestamp: String
    let deviceModel: String
    let osVersion: String
    var address: String?
}
