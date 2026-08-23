# 📍 GeolocationApp (iOS SwiftUI)

**GeolocationApp** est une application iOS native développée en **Swift** et **SwiftUI**. Elle permet la capture précise de coordonnées GPS, le géocodage inverse automatique d'adresses, le suivi d'itinéraires en temps réel avec calcul de distance et vitesse, ainsi que l'archivage local et le partage des données enregistrées.

---

## 🚀 Fonctionnalités Principales

* **📍 Relevé GPS Instantané :** Capture de la latitude, longitude, précision du signal, horodatage et modèle de l'appareil.
* **🏠 Géocodage Inverse :** Conversion automatique des coordonnées GPS brutes en adresse postale lisible via le framework `CoreLocation`.
* **🗺️ Carte Interactive Native :** Intégration de `MapKit` pour afficher la position exacte avec un marqueur dynamique.
* **🏃 Mode Trajet & Randonnée (Temps Réel) :**
  * Tracé d'itinéraire en direct sur la carte (`MapPolyline`).
  * Calcul dynamique de la vitesse (km/h) et de la distance totale parcourue (m / km).
* **💾 Historique Persistant :** Enregistrement local des données au format JSON dans le répertoire `Documents` de l'application.
* **📤 Partage & Intégrations :**
  * Ouverture directe du point GPS dans **Apple Maps**.
  * Envoi des relevés par **SMS** ou **E-mail** pré-formatés.
  * Suppression sélective des relevés archivés (icône poubelle).

---

## 🛠️ Stack Technique

* **Langage :** Swift 5
* **Interface :** SwiftUI
* **Frameworks iOS Natifs :**
  * `CoreLocation` (Gestion des permissions et capture GPS)
  * `MapKit` (Affichage cartographique et tracés polylignes)
  * `Combine` (Gestion des états réactifs et propriétés `@Published`)
* **Stockage :** JSON local (`FileManager`)
* **Compatibilité :** iOS 17.0+

---

## 📁 Architecture du Projet

Le projet suit une architecture modulaire et propre (type MVVM) :

```text
GeolocationApp/
│
├── App/
│   └── GeolocationAppApp.swift        # Point d'entrée de l'application (@main)
│
├── Models/
│   └── LocationInfo.swift             # Structure de données (Codable & Identifiable)
│
├── Services/
│   └── LocationManager.swift          # Service CoreLocation (GPS, Géocodage, Tracking)
│
├── Views/
│   ├── HomeScreenView.swift           # Écran principal (Capture & Dernier relevé)
│   ├── TrackingScreenView.swift       # Écran Trajet / Randonnée (Temps réel)
│   ├── HistoryScreenView.swift        # Écran Historique (Liste & Partage)
│   └── Components/
│       └── MapView.swift              # Composant Carte MapKit réutilisable
│
└── Resources/
    ├── Assets.xcassets                # Icônes et ressources graphiques
    └── Info.plist                     # Descriptions d'utilisation de la géolocalisation
```

## 🔑 Permissions Requises (Info.plist)

Pour fonctionner correctement, l'application requiert les clés d'autorisation GPS suivantes dans `Info.plist` :

| Clé | Valeur / Description |
|---|---|
| `NSLocationWhenInUseUsageDescription` | Cette application a besoin d'accéder à votre position GPS pour enregistrer vos coordonnées. |
| `NSLocationAlwaysAndWhenInUseUsageDescription` | Cette application a besoin d'accéder à votre position GPS pour enregistrer vos coordonnées. |
| `…` | … |

## 💻 Installation et Configuration

### a. Cloner le dépôt :

```bash
git clone [https://github.com/votre-compte/GeolocationApp.git](https://github.com/votre-compte/GeolocationApp.git)
cd GeolocationApp
```

### b. Ouvrir dans Xcode :

Double-cliquez sur `GeolocationApp.xcodeproj` ou ouvrez Xcode et sélectionnez le dossier du projet.

### c. Configurer la signature (Signing & Capabilities) :

- Dans Xcode, sélectionnez la cible **GeolocationApp**.
- Dans l'onglet **Signing & Capabilities**, choisissez votre équipe (*Personal Team*).

### d. Exécuter :

Sélectionnez un simulateur iOS ou votre iPhone physique (`Cmd + R`).

## 👤 Auteur

- **Daniel Ianos** — *Développeur Web & Mobile*
