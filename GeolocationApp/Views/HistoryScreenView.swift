import SwiftUI

struct HistoryScreenView: View {
    @Binding var history: [LocationInfo]
    var onSave: () -> Void

    var body: some View {
        List {
            ForEach(history) { item in
                VStack(alignment: .leading, spacing: 8) {
                    Text("Position du \(item.timestamp)")
                        .font(.headline)
                    
                    if let addr = item.address {
                        Text(addr)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Text("Coordonnées: \(item.latitude), \(item.longitude)")
                        .font(.caption)
                        .foregroundColor(.gray)

                    // Barre d'actions
                    HStack(spacing: 24) {
                        // Carte Apple Maps
                        Button(action: { openAppleMaps(item: item) }) {
                            Image(systemName: "map.fill")
                                .foregroundColor(.blue)
                        }
                        
                        // SMS
                        Button(action: { sendSMS(item: item) }) {
                            Image(systemName: "message.fill")
                                .foregroundColor(.green)
                        }

                        // E-mail
                        Button(action: { sendEmail(item: item) }) {
                            Image(systemName: "envelope.fill")
                                .foregroundColor(.orange)
                        }

                        Spacer()

                        // Bouton Supprimer (Poubelle)
                        Button(action: { deleteSpecificItem(item: item) }) {
                            Image(systemName: "trash.fill")
                                .foregroundColor(.red)
                        }
                    }
                    .buttonStyle(BorderlessButtonStyle())
                    .padding(.top, 6)
                }
                .padding(.vertical, 4)
            }
            .onDelete(perform: deleteItem)
        }
        .navigationTitle("Historique")
    }

    private func deleteItem(at offsets: IndexSet) {
        history.remove(atOffsets: offsets)
        onSave()
    }

    private func deleteSpecificItem(item: LocationInfo) {
        if let index = history.firstIndex(where: { $0.id == item.id }) {
            history.remove(at: index)
            onSave()
        }
    }

    private func openAppleMaps(item: LocationInfo) {
        if let url = URL(string: "http://maps.apple.com/?q=\(item.latitude),\(item.longitude)") {
            UIApplication.shared.open(url)
        }
    }

    private func sendSMS(item: LocationInfo) {
        let body = formatMessage(item: item)
        if let encoded = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let url = URL(string: "sms:&body=\(encoded)") {
            UIApplication.shared.open(url)
        }
    }

    private func sendEmail(item: LocationInfo) {
        let subject = "Relevé de Position GPS"
        let body = formatMessage(item: item)
        
        if let encodedSubject = subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let encodedBody = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let url = URL(string: "mailto:?subject=\(encodedSubject)&body=\(encodedBody)") {
            UIApplication.shared.open(url)
        }
    }

    private func formatMessage(item: LocationInfo) -> String {
        return """
        📍 Position Géographique (\(item.timestamp))
        - Adresse : \(item.address ?? "Non disponible")
        - Coordonnées : \(item.latitude), \(item.longitude)
        - Précision : \(item.accuracy) m
        📱 Appareil : \(item.deviceModel) (\(item.osVersion))
        """
    }
}
