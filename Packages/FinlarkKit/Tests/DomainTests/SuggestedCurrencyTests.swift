import Foundation
import Testing

@testable import Domain

struct SuggestedCurrencyTests {
    @Test(
        "ONB-001: the device locale's currency is suggested",
        arguments: [("es_ES", "EUR"), ("en_US", "USD"), ("ja_JP", "JPY"), ("en_GB", "GBP"), ("ar_KW", "KWD")]
    )
    func localeCurrencyIsSuggested(localeIdentifier: String, code: String) {
        #expect(Currency.suggested(for: Locale(identifier: localeIdentifier)).code == code)
    }

    @Test("ONB-001: US dollars are suggested when the locale has no currency", arguments: ["en", "es"])
    func usDollarsWithoutLocaleCurrency(localeIdentifier: String) {
        #expect(Currency.suggested(for: Locale(identifier: localeIdentifier)).code == "USD")
    }

    @Test("ONB-001: US dollars are suggested when the user can't pick the locale's currency")
    func usDollarsWhenLocaleCurrencyIsntSelectable() {
        let selectable = Currency.selectable.filter { $0.code != "EUR" }
        #expect(Currency.suggested(for: Locale(identifier: "es_ES"), from: selectable).code == "USD")
    }

    @Test("ONB-001: US dollars are a currency the user can pick")
    func usDollarsAreSelectable() {
        #expect(Currency.selectable.contains(Currency.usDollar))
    }
}
