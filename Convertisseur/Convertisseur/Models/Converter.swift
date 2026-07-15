//
//  Converter.swift
//  Convertisseur
//

import Foundation

enum Converter {
    /// Taux fixe indicatif (1 EUR → USD). À titre démonstratif.
    static let euroToDollarRate: Double = 1.09

    static let kmToMilesFactor: Double = 0.621_371
    static let milesToKmFactor: Double = 1.609_344

    static func convert(
        _ value: Double,
        type: ConversionType,
        reversed: Bool
    ) -> String {
        let result: Double
        let unit: String

        switch type {
        case .currency:
            if reversed {
                result = value / euroToDollarRate
                unit = "€"
            } else {
                result = value * euroToDollarRate
                unit = "$"
            }

        case .distance:
            if reversed {
                result = value * milesToKmFactor
                unit = "km"
            } else {
                result = value * kmToMilesFactor
                unit = "miles"
            }

        case .temperature:
            if reversed {
                result = (value - 32) / 1.8
                unit = "°C"
            } else {
                result = (value * 1.8) + 32
                unit = "°F"
            }
        }

        return String(format: "%.2f %@", result, unit)
    }

    static func title(for type: ConversionType, reversed: Bool) -> String {
        let first = reversed ? type.toUnit : type.fromUnit
        let second = reversed ? type.fromUnit : type.toUnit
        return "Convertir \(first) en \(second)"
    }
}
