import Foundation

// An amount as the user types it, kept as text so it never passes through floating point (NFR-005).
enum AmountText {
    // Keeps the whole part to 9 digits, so every amount fits in Int64 minor units (ADR-0005).
    static let maximumWholeDigits = 9

    // Keeps digits and one decimal separator ("." or "," are both accepted), limits the fraction to the currency's
    // minor-unit digits, and drops leading zeros.
    static func sanitized(_ text: String, fractionDigits: Int, decimalSeparator: String) -> String {
        let allowed = text.filter { $0.isASCII && ($0.isWholeNumber || isSeparator($0)) }
        let separatorIndex = allowed.firstIndex(where: isSeparator)
        let whole = allowed[..<(separatorIndex ?? allowed.endIndex)].filter(\.isWholeNumber)
        let trimmedWhole = String(whole.drop { $0 == "0" }.prefix(maximumWholeDigits))
        let wholePart = trimmedWhole.isEmpty && !whole.isEmpty ? "0" : trimmedWhole

        guard fractionDigits > 0, let separatorIndex else {
            return wholePart
        }
        let fraction = allowed[allowed.index(after: separatorIndex)...].filter(\.isWholeNumber).prefix(fractionDigits)
        return (wholePart.isEmpty ? "0" : wholePart) + decimalSeparator + fraction
    }

    // ONB-002: empty text is zero. nil when the text isn't a number.
    static func decimal(from text: String, decimalSeparator: String) -> Decimal? {
        guard !text.isEmpty else {
            return .zero
        }
        let normalized = text.replacingOccurrences(of: decimalSeparator, with: ".")
        return Decimal(string: normalized, locale: Locale(identifier: "en_US_POSIX"))
    }

    private static func isSeparator(_ character: Character) -> Bool {
        character == "." || character == ","
    }
}
