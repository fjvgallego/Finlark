import Domain
import Foundation
import SwiftData
import Testing

@testable import Persistence

struct CompleteOnboardingTests {
    private let container: ModelContainer
    private let completeOnboarding: CompleteOnboarding
    private let date = Date(timeIntervalSince1970: 1_796_000_000)
    private let zeroDollars: Money

    init() throws {
        container = try ModelContainer.inMemory()
        completeOnboarding = CompleteOnboarding(context: container.mainContext)
        zeroDollars = .zero(in: try #require(Currency(code: "USD")))
    }

    @Test("ONB-002: the default account gets the starting balance in the home currency")
    func createsDefaultAccount() throws {
        let euro = try #require(Currency(code: "EUR"))

        try completeOnboarding(startingBalance: Money(minorUnits: 125_050, currency: euro), at: date)

        let accounts = try container.mainContext.fetch(FetchDescriptor<Account>())
        let account = try #require(accounts.first)
        #expect(accounts.count == 1)
        #expect(account.seedKey == "account.default")
        #expect(account.currencyCode == "EUR")
        #expect(account.startingBalanceMinorUnits == 125_050)
        #expect(account.createdAt == date)
        #expect(!account.name.isEmpty)
    }

    @Test("ONB-002: the starting balance can be zero or negative", arguments: [Int64(0), -4_200])
    func acceptsZeroAndNegative(minorUnits: Int64) throws {
        let yen = try #require(Currency(code: "JPY"))

        try completeOnboarding(startingBalance: Money(minorUnits: minorUnits, currency: yen), at: date)

        let account = try #require(try container.mainContext.fetch(FetchDescriptor<Account>()).first)
        #expect(account.startingBalance == Money(minorUnits: minorUnits, currency: yen))
    }

    @Test("ONB-004: the default categories are created, 12 for expenses and 4 for income")
    func createsDefaultCategories() throws {
        try completeOnboarding(startingBalance: zeroDollars, at: date)

        let categories = try container.mainContext.fetch(FetchDescriptor<Persistence.Category>())
        #expect(categories.filter { $0.kindValue == .expense }.count == 12)
        #expect(categories.filter { $0.kindValue == .income }.count == 4)
        #expect(categories.allSatisfy { $0.colorValue != nil && !$0.symbol.isEmpty && !$0.name.isEmpty })
    }

    @Test("ADR-0004: every default category has its own seed key")
    func defaultCategoriesHaveSeedKeys() throws {
        try completeOnboarding(startingBalance: zeroDollars, at: date)

        let seedKeys = try container.mainContext.fetch(FetchDescriptor<Persistence.Category>()).compactMap(\.seedKey)
        #expect(seedKeys.count == 16)
        #expect(Set(seedKeys).count == 16)
        #expect(seedKeys.contains("category.expense.groceries"))
        #expect(seedKeys.contains("category.income.salary"))
    }

    @Test("NFR-012: the account and categories are saved together")
    func savesOnce() throws {
        try completeOnboarding(startingBalance: zeroDollars, at: date)

        let freshContext = ModelContext(container)
        #expect(!container.mainContext.hasChanges)
        #expect(try freshContext.fetchCount(FetchDescriptor<Account>()) == 1)
        #expect(try freshContext.fetchCount(FetchDescriptor<Persistence.Category>()) == 16)
    }

    @Test("ADR-0004: onboarding doesn't create a second default account")
    func refusesSecondOnboarding() throws {
        try completeOnboarding(startingBalance: zeroDollars, at: date)

        #expect(throws: CompleteOnboardingError.alreadyCompleted) {
            try completeOnboarding(startingBalance: zeroDollars, at: date)
        }
        #expect(try container.mainContext.fetchCount(FetchDescriptor<Account>()) == 1)
        #expect(try container.mainContext.fetchCount(FetchDescriptor<Persistence.Category>()) == 16)
    }
}
