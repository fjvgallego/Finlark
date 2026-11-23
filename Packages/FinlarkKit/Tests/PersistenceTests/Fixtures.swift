import Domain
import Foundation
import SwiftData
import Testing

@testable import Persistence

enum Fixtures {
    static let createdAt = Date(timeIntervalSince1970: 1_800_000_000)

    // Saves the model and fetches it back through the container's main context, so what the test reads comes from the
    // store. The container has to outlive the returned model.
    static func stored<Model: PersistentModel>(_ model: Model, in container: ModelContainer) throws -> Model {
        let context = ModelContext(container)
        context.insert(model)
        try context.save()
        return try #require(try container.mainContext.fetch(FetchDescriptor<Model>()).first)
    }

    static func day() throws -> Day {
        try #require(Day(yyyymmdd: 2026_11_23))
    }

    static func euro() throws -> Currency {
        try currency("EUR")
    }

    static func currency(_ code: String) throws -> Currency {
        try #require(Currency(code: code))
    }

    static func money(_ amount: String, _ code: String = "EUR") throws -> Money {
        let decimal = try #require(Decimal(string: amount))
        return try #require(Money(decimal, currency: try currency(code)))
    }

    static func transaction(
        amount: Money? = nil,
        day: Day? = nil,
        split: (mode: SplitMode, userShare: Money)? = nil,
        recurrence: (templateID: UUID, occurrenceDay: Day)? = nil
    ) throws -> Transaction {
        try Transaction(
            createdAt: createdAt,
            kind: .expense,
            amount: amount ?? money("30.00"),
            day: day ?? Self.day(),
            note: "Dinner",
            split: split,
            recurrence: recurrence
        )
    }

    static func splitTransactionFromTemplate() throws -> Transaction {
        try transaction(split: (.equal, money("10.00")), recurrence: (UUID(), day()))
    }

    static func templateRevision(
        amount: Money? = nil,
        effectiveDay: Day? = nil,
        startDay: Day? = nil,
        endDay: Day? = nil
    ) throws -> TemplateRevision {
        try TemplateRevision(
            createdAt: createdAt,
            effectiveDay: effectiveDay ?? day(),
            kind: .expense,
            amount: amount ?? money("9.99"),
            note: "Streaming",
            frequency: .monthly,
            startDay: startDay ?? day(),
            endDay: endDay,
            isPaused: false
        )
    }

    static func account() throws -> Account {
        try Account(createdAt: createdAt, name: "Main", startingBalance: money("0"), seedKey: "account.default")
    }

    static func category() -> Persistence.Category {
        Category(
            createdAt: createdAt,
            name: "Groceries",
            kind: .expense,
            symbolName: "cart",
            colorName: "green",
            seedKey: "category.expense.groceries"
        )
    }

    static func share() throws -> Share {
        try Share(createdAt: createdAt, amount: money("10.00"), sortIndex: 0)
    }

    static func splitItem() throws -> SplitItem {
        try SplitItem(createdAt: createdAt, name: "Pizza", amount: money("12.00"), sortIndex: 0, includesUser: true)
    }

    static func repayment() throws -> Repayment {
        try Repayment(createdAt: createdAt, amount: money("5"), day: day())
    }

    static func occurrenceRecord() throws -> OccurrenceRecord {
        OccurrenceRecord(createdAt: createdAt, templateID: UUID(), occurrenceDay: try day(), outcome: .confirmed)
    }

    static func plannedAmount(amount: Money?) throws -> PlannedAmount {
        try PlannedAmount(createdAt: createdAt, fromMonth: Period(containing: day()), amount: amount, currency: euro())
    }
}
