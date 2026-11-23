import Domain
import SwiftData
import Testing

@testable import Persistence

struct StoredMoneyTests {
    @Test(
        "ADR-0005: amounts round-trip through the store as minor units",
        arguments: [
            ("12.34", "EUR", 1234),
            ("1500", "JPY", 1500),
            ("1.234", "KWD", 1234),
            // ONB-002: a starting balance can be negative.
            ("-250.50", "EUR", -25050),
        ] as [(String, String, Int64)]
    )
    func amountRoundTrip(amount: String, code: String, minorUnits: Int64) throws {
        let money = try Fixtures.money(amount, code)
        let container = try ModelContainer.inMemory()
        let context = ModelContext(container)
        context.insert(
            try Account(createdAt: Fixtures.createdAt, name: "Main", startingBalance: money, seedKey: "account.default")
        )
        try context.save()

        let stored = try #require(try ModelContext(container).fetch(FetchDescriptor<Account>()).first)

        #expect(stored.startingBalanceMinor == minorUnits)
        #expect(stored.currencyCode == code)
        #expect(stored.startingBalance == money)
    }

    @Test("ADR-0012: a cleared planned amount round-trips through the store without an amount")
    func clearedPlannedAmountRoundTrip() throws {
        let container = try ModelContainer.inMemory()
        let context = ModelContext(container)
        context.insert(
            try PlannedAmount(
                createdAt: Fixtures.createdAt,
                fromMonth: Period(containing: try Fixtures.day()),
                amount: nil,
                currency: try Fixtures.euro()
            )
        )
        try context.save()

        let stored = try #require(try ModelContext(container).fetch(FetchDescriptor<PlannedAmount>()).first)

        #expect(stored.amount == nil)
        #expect(stored.isReadable)
    }

    enum AmountProperty: CaseIterable {
        case accountStartingBalance
        case transactionAmount
        case transactionUserShare
        case shareAmount
        case splitItemAmount
        case repaymentAmount
        case templateRevisionAmount
        case plannedAmount
    }

    @Test(
        "ADR-0005: a model reads back from the store the amount it was created with",
        arguments: AmountProperty.allCases
    )
    func modelReadsBackAmount(property: AmountProperty) throws {
        let amount = try Fixtures.money("12.34")
        let createdAt = Fixtures.createdAt
        let container = try ModelContainer.inMemory()

        let readBack: Money? =
            switch property {
            case .accountStartingBalance:
                try Fixtures.stored(
                    Account(createdAt: createdAt, name: "Main", startingBalance: amount, seedKey: nil),
                    in: container
                ).startingBalance
            case .transactionAmount:
                try Fixtures.stored(Fixtures.transaction(amount: amount), in: container).amount
            case .transactionUserShare:
                try Fixtures.stored(Fixtures.transaction(split: (.equal, amount)), in: container).userShare
            case .shareAmount:
                try Fixtures.stored(Share(createdAt: createdAt, amount: amount, sortIndex: 0), in: container).amount
            case .splitItemAmount:
                try Fixtures.stored(
                    SplitItem(createdAt: createdAt, name: "Pizza", amount: amount, sortIndex: 0, includesUser: true),
                    in: container
                ).amount
            case .repaymentAmount:
                try Fixtures.stored(Repayment(createdAt: createdAt, amount: amount, day: Fixtures.day()), in: container)
                    .amount
            case .templateRevisionAmount:
                try Fixtures.stored(Fixtures.templateRevision(amount: amount), in: container).amount
            case .plannedAmount:
                try Fixtures.stored(Fixtures.plannedAmount(amount: amount), in: container).amount
            }

        #expect(readBack == amount)
    }

    @Test("ADR-0005: an amount with more decimal places than its currency allows can't be stored")
    func tooManyDecimalPlaces() {
        #expect(throws: MoneyError.tooManyDecimalPlaces) {
            try Share(createdAt: Fixtures.createdAt, amount: try Fixtures.money("12.345"), sortIndex: 0)
        }
    }

    @Test("ADR-0012: a user share in another currency than the transaction's can't be stored")
    func userShareCurrencyMismatch() {
        #expect(throws: MoneyError.currencyMismatch) {
            try Fixtures.transaction(split: (.equal, Fixtures.money("10.00", "USD")))
        }
    }

    @Test("ADR-0012: a planned amount in another currency than its own can't be stored")
    func plannedAmountCurrencyMismatch() {
        #expect(throws: MoneyError.currencyMismatch) {
            try PlannedAmount(
                createdAt: Fixtures.createdAt,
                fromMonth: Period(containing: try Fixtures.day()),
                amount: try Fixtures.money("10.00", "USD"),
                currency: try Fixtures.euro()
            )
        }
    }
}
