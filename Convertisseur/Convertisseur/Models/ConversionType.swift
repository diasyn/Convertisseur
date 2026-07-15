//
//  ConversionType.swift
//  Convertisseur
//

import Foundation

enum ConversionType: String, CaseIterable, Identifiable, Hashable {
    case currency = "Devise"
    case distance = "Distance"
    case temperature = "Température"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .currency: return "money"
        case .distance: return "distance"
        case .temperature: return "thermometer"
        }
    }

    var fromUnit: String {
        switch self {
        case .currency: return "euro"
        case .distance: return "km"
        case .temperature: return "celsius"
        }
    }

    var toUnit: String {
        switch self {
        case .currency: return "dollar"
        case .distance: return "miles"
        case .temperature: return "fahrenheit"
        }
    }

    var inputPrompt: String {
        switch self {
        case .currency: return "Montant à convertir"
        case .distance: return "Distance à convertir"
        case .temperature: return "Température à convertir"
        }
    }
}
