
import XCTest
@testable import GreenhouseApp

final class TemperatureConverterTests: XCTestCase {

    // Test 1: Standard temperature conversion
    func testStandardTemperatureConversion() throws {
        let celsius = try XCTUnwrap(
            TemperatureConverter.celsius(from: 300)
        )

        let fahrenheit = try XCTUnwrap(
            TemperatureConverter.fahrenheit(from: 300)
        )

        XCTAssertEqual(celsius, 26.85, accuracy: 0.001)
        XCTAssertEqual(fahrenheit, 80.33, accuracy: 0.001)
    }

    // Test 2: Conversion consistency
    func testConversionConsistency() throws {
        let celsius = try XCTUnwrap(
            TemperatureConverter.celsius(from: 300)
        )

        let fahrenheit = try XCTUnwrap(
            TemperatureConverter.fahrenheit(from: 300)
        )

        XCTAssertEqual(
            fahrenheit,
            (celsius * 9 / 5) + 32,
            accuracy: 0.001
        )
    }

    // Test 3: Absolute zero
    func testAbsoluteZeroConversion() throws {
        let celsius = try XCTUnwrap(
            TemperatureConverter.celsius(from: 0)
        )

        let fahrenheit = try XCTUnwrap(
            TemperatureConverter.fahrenheit(from: 0)
        )

        XCTAssertEqual(celsius, -273.15, accuracy: 0.001)
        XCTAssertEqual(fahrenheit, -459.67, accuracy: 0.001)
    }

    // Test 4: Negative Kelvin
    func testNegativeKelvinValue() {
        XCTAssertNil(TemperatureConverter.celsius(from: -5))
        XCTAssertNil(TemperatureConverter.fahrenheit(from: -5))
    }

    // Test 5: Missing sensor reading
    func testMissingTemperatureReading() {
        XCTAssertNil(TemperatureConverter.celsius(from: nil))
        XCTAssertNil(TemperatureConverter.fahrenheit(from: nil))
    }

    // Test 6: Unexpected temperature spike
    func testUnexpectedTemperatureSpike() {
        XCTAssertNil(TemperatureConverter.celsius(from: 500))
        XCTAssertNil(TemperatureConverter.fahrenheit(from: 500))
    }

    // Test 7: Non-finite readings
    func testNonFiniteTemperatureValues() {
        XCTAssertNil(TemperatureConverter.celsius(from: Double.nan))
        XCTAssertNil(TemperatureConverter.celsius(from: Double.infinity))
    }
}
