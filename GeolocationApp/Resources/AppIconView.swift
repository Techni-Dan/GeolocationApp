//
//  AppIconView.swift
//  GeolocationApp
//
//  Created by Ianos Daniel on 23/08/2026.
//

import SwiftUI

struct AppIconView: View {
    var body: some View {
        ZStack {
            // Fond dégradé moderne style iOS
            LinearGradient(
                colors: [Color.blue, Color(red: 0.1, green: 0.3, blue: 0.9)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            // Cercles d'onde radar/GPS en arrière-plan
            Circle()
                .stroke(Color.white.opacity(0.15), lineWidth: 12)
                .frame(width: 280, height: 280)
            
            Circle()
                .stroke(Color.white.opacity(0.25), lineWidth: 8)
                .frame(width: 200, height: 200)

            // Pin de localisation principal avec ombre
            Image(systemName: "location.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 220, height: 220)
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 8)
            
            // Accent de brillance
            Circle()
                .fill(Color.cyan)
                .frame(width: 45, height: 45)
                .offset(x: 0, y: -40)
        }
        .frame(width: 1024, height: 1024) // Format standard App Store
        .clipShape(RoundedRectangle(cornerRadius: 0)) // Xcode applique les coins arrondis automatiquement
    }
}

#Preview {
    AppIconView()
        .frame(width: 300, height: 300)
}
