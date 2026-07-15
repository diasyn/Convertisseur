//
//  ConverterTests.swift
//  ConvertisseurTests
//

import XCTest
@testable import Convertisseur

final class ConverterTests: XCTestCase {

    func testCelsiusToFahrenheit() {
        let result = Converter.convert(0, type: .temperature, reversed: false)
        XCTAssertEqual(result, "32.00 °F")
    }

    func testFahrenheitToCelsius() {
        let result = Converter.convert(212, type: .temperature, reversed: true)
        XCTAssertEqual(result, "100.00 °C")
    }

    func testKmToMiles() {
        let result = Converter.convert(1, type: .distance, reversed: false)
        XCTAssertEqual(result, "0.62 miles")
    }

    func testMilesToKm() {
        let result = Converter.convert(1, type: .distance, reversed: true)
        XCTAssertEqual(result, "1.61 km")
    }

    func testEuroToDollar() {
        let result = Converter.convert(10, type: .currency, reversed: false)
        XCTAssertEqual(result, "10.90 $")
    }

    func testDollarToEuro() {
        let result = Converter.convert(1.09, type: .currency, reversed: true)
        XCTAssertEqual(result, "1.00 €")
    }

    func testTitleForwardAndReverse() {
        XCTAssertEqual(
            Converter.title(for: .distance, reversed: false),
            "Convertir km en miles"
        )
        XCTAssertEqual(
            Converter.title(for: .distance, reversed: true),
            "Convertir miles en km"
        )
    }
}
