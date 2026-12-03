
import Foundation

class TemperatureConverter {

    static let maximumValidKelvin = 373.15

    static func isValid(_ kelvin: Double?) -> Bool {
        guard let kelvin = kelvin else {
            return false
        }

        return kelvin.isFinite &&
               kelvin >= 0 &&
               kelvin <= maximumValidKelvin
    }

    static func celsius(from kelvin: Double?) -> Double? {
        guard isValid(kelvin), let value = kelvin else {
            return nil
        }

        return value - 273.15
    }

    static func fahrenheit(from kelvin: Double?) -> Double? {
        guard let celsius = celsius(from: kelvin) else {
            return nil
        }

        return (celsius * 9 / 5) + 32
    }
}
