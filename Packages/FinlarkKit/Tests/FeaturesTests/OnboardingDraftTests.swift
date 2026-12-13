import Domain
import Foundation
import Testing

@testable import Features

struct OnboardingDraftTests {
    @Test("ONB-001: the draft starts with the device locale's currency")
    func startsWithRegionCurrency() {
        #expect(OnboardingDraft(locale: Locale(identifier: "es_ES")).currency.code == "EUR")
    }

    @Test("ONB-002: an empty starting balance is zero")
    func emptyStartingBalanceIsZero() throws {
        let draft = OnboardingDraft(locale: Locale(identifier: "es_ES"))
        let balance = try #require(draft.startingBalance)
        #expect(balance.isZero)
        #expect(balance.currency.code == "EUR")
    }

    @Test("ONB-002: an overdrawn account starts below zero")
    func overdrawnIsNegative() throws {
        let draft = OnboardingDraft(locale: Locale(identifier: "es_ES"))
        draft.balanceText = "120,50"
        draft.isOverdrawn = true
        let balance = try #require(draft.startingBalance)
        #expect(balance.amount == Decimal(string: "-120.5"))
    }

    @Test("ADR-0005: choosing a currency with fewer decimal places trims the typed fraction")
    func choosingCurrencyTrimsFraction() throws {
        let draft = OnboardingDraft(locale: Locale(identifier: "en_US"))
        draft.balanceText = "1500.75"
        draft.choose(try #require(Currency(code: "JPY")))
        #expect(draft.balanceText == "1500")
        #expect(draft.startingBalance?.amount == 1500)
    }
}
