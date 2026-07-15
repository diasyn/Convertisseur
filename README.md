# Convertisseur

Application iOS moderne pour convertir devises, distances et températures.

## Fonctionnalités

- **Devise** — euro ↔ dollar (taux indicatif configurable)
- **Distance** — kilomètres ↔ miles
- **Température** — Celsius ↔ Fahrenheit
- Inversion instantanée du sens de conversion
- Interface SwiftUI avec le fond et les icônes d’origine

## Prérequis

- macOS avec **Xcode 15+**
- iOS **17.0** ou plus récent (simulateur ou appareil)

## Ouvrir et lancer

1. Ouvrir `Convertisseur/Convertisseur.xcodeproj` dans Xcode
2. Choisir un simulateur iPhone
3. Appuyer sur **Run** (⌘R)

## Tests

Dans Xcode : **Product → Test** (⌘U), ou :

```bash
cd Convertisseur
xcodebuild test \
  -scheme Convertisseur \
  -destination 'platform=iOS Simulator,name=iPhone 16'
```

## Structure

```
Convertisseur/
├── Convertisseur/
│   ├── ConvertisseurApp.swift
│   ├── Models/          # Types et formules de conversion
│   ├── Views/           # Écrans SwiftUI
│   └── Assets.xcassets
└── ConvertisseurTests/  # Tests unitaires des formules
```

## Version

**2.0** — réécriture SwiftUI (UIKit / Storyboards retirés).
