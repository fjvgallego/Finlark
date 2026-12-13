import Domain
import Foundation
import Testing

@testable import Features

struct CurrencyDisplayTests {
    @Test(
        "NFR-004: the symbol sits on the side the user's locale writes it",
        arguments: [
            ("en_US", "USD", true), ("es_ES", "EUR", false), ("nl_NL", "EUR", true), ("ar_EG", "EGP", false),
            ("fa_IR", "IRR", true),
        ]
    )
    func symbolFollowsLocale(localeIdentifier: String, code: String, isLeading: Bool) throws {
        let currency = try #require(Currency(code: code))
        #expect(currency.isSymbolLeading(in: Locale(identifier: localeIdentifier)) == isLeading)
    }
}
