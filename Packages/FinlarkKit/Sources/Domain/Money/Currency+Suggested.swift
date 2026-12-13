import Foundation

extension Currency {
    // ONB-001: the device locale's currency when the user can pick it, otherwise US dollars.
    public static func suggested(for locale: Locale) -> Currency {
        suggested(for: locale, from: selectable)
    }

    static func suggested(for locale: Locale, from selectable: [Currency]) -> Currency {
        if let code = locale.currency?.identifier, let currency = Currency(code: code), selectable.contains(currency) {
            return currency
        }
        return usDollar
    }

    // ADR-0014: a code is never removed from the table, so USD is always there.
    static let usDollar: Currency = {
        guard let currency = Currency(code: "USD") else {
            preconditionFailure("The ISO 4217 table has no USD.")
        }
        return currency
    }()
}
