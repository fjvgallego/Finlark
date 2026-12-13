import Domain
import Foundation
import Observation

// What the user has entered during onboarding, until Done saves it.
@Observable
final class OnboardingDraft {
    // ONB-001: starts as the device locale's currency.
    private(set) var currency: Currency
    // The starting balance as typed, without its sign. Empty means zero (ONB-002).
    var balanceText = ""
    // The decimal pad has no minus key, so a switch makes the starting balance negative (ONB-002).
    var isOverdrawn = false

    @ObservationIgnored private let decimalSeparator: String

    init(locale: Locale) {
        self.currency = Currency.suggested(for: locale)
        self.decimalSeparator = locale.decimalSeparator ?? "."
    }

    // A currency with fewer decimal places, like JPY, trims what was typed.
    func choose(_ currency: Currency) {
        self.currency = currency
        sanitizeBalanceText()
    }

    func sanitizeBalanceText() {
        let sanitized = AmountText.sanitized(
            balanceText,
            fractionDigits: currency.minorUnitDigits,
            decimalSeparator: decimalSeparator
        )
        if sanitized != balanceText {
            balanceText = sanitized
        }
    }

    var startingBalance: Money? {
        guard let amount = AmountText.decimal(from: balanceText, decimalSeparator: decimalSeparator),
            let money = Money(amount, currency: currency)
        else {
            return nil
        }
        return isOverdrawn ? money.negated() : money
    }
}
