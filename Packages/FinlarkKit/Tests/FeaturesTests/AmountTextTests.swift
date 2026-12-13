import Foundation
import Testing

@testable import Features

struct AmountTextTests {
    @Test(
        "ONB-002: typed text keeps digits and one decimal separator",
        arguments: [
            ("12a3", "123"), ("1,5", "1,5"), ("1.5", "1,5"), ("1,2,3", "1,23"), ("-12", "12"), ("", ""),
        ]
    )
    func keepsDigitsAndOneSeparator(typed: String, kept: String) {
        #expect(AmountText.sanitized(typed, fractionDigits: 2, decimalSeparator: ",") == kept)
    }

    @Test(
        "ADR-0005: the fraction stops at the currency's minor-unit digits",
        arguments: [(2, "1.239", "1.23"), (3, "1.2399", "1.239"), (0, "1.5", "1")]
    )
    func limitsFractionDigits(fractionDigits: Int, typed: String, kept: String) {
        #expect(AmountText.sanitized(typed, fractionDigits: fractionDigits, decimalSeparator: ".") == kept)
    }

    @Test("ONB-002: leading zeros are dropped", arguments: [("007", "7"), ("0", "0"), ("000", "0"), (".5", "0.5")])
    func dropsLeadingZeros(typed: String, kept: String) {
        #expect(AmountText.sanitized(typed, fractionDigits: 2, decimalSeparator: ".") == kept)
    }

    @Test("ADR-0005: the whole part stops at 9 digits, so the amount fits in Int64 minor units")
    func limitsWholeDigits() {
        #expect(AmountText.sanitized("12345678901", fractionDigits: 2, decimalSeparator: ".") == "123456789")
    }

    @Test("ONB-002: empty text is zero")
    func emptyIsZero() {
        #expect(AmountText.decimal(from: "", decimalSeparator: ",") == .zero)
    }

    @Test("NFR-005: typed text becomes an exact decimal", arguments: [("1250,5", ","), ("1250.5", ".")])
    func parsesExactDecimal(text: String, separator: String) {
        #expect(AmountText.decimal(from: text, decimalSeparator: separator) == Decimal(string: "1250.5"))
    }
}
