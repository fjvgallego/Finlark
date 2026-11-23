import Domain
import Foundation
import SwiftData
import Testing

@testable import Persistence

struct StoredValueTests {
    enum Enumeration: CaseIterable {
        case transactionKind
        case splitMode
        case recurrenceFrequency
        case occurrenceOutcome

        var everyCaseReadsBack: Bool {
            switch self {
            case .transactionKind:
                TransactionKind.allCases.allSatisfy { TransactionKind(storedValue: $0.storedValue) == $0 }
            case .splitMode: SplitMode.allCases.allSatisfy { SplitMode(storedValue: $0.storedValue) == $0 }
            case .recurrenceFrequency:
                RecurrenceFrequency.allCases.allSatisfy { RecurrenceFrequency(storedValue: $0.storedValue) == $0 }
            case .occurrenceOutcome:
                OccurrenceOutcome.allCases.allSatisfy { OccurrenceOutcome(storedValue: $0.storedValue) == $0 }
            }
        }

        func reads(_ storedValue: String) -> Bool {
            switch self {
            case .transactionKind: TransactionKind(storedValue: storedValue) != nil
            case .splitMode: SplitMode(storedValue: storedValue) != nil
            case .recurrenceFrequency: RecurrenceFrequency(storedValue: storedValue) != nil
            case .occurrenceOutcome: OccurrenceOutcome(storedValue: storedValue) != nil
            }
        }
    }

    enum DayProperty: CaseIterable {
        case transactionDay
        case transactionRecurringOccurrenceDay
        case repaymentDay
        case templateRevisionEffectiveDay
        case templateRevisionStartDay
        case templateRevisionEndDay
        case occurrenceRecordDay
    }

    enum OptionalProperty: CaseIterable {
        case accountSeedKey
        case transactionSplitMode
        case transactionRecurringTemplateID
    }

    @Test(
        "ADR-0012: enumerations are stored as these raw values",
        arguments: [
            (TransactionKind.expense.storedValue, "expense"),
            (TransactionKind.income.storedValue, "income"),
            (SplitMode.equal.storedValue, "equal"),
            (SplitMode.exactAmounts.storedValue, "exactAmounts"),
            (SplitMode.byItem.storedValue, "byItem"),
            (RecurrenceFrequency.weekly.storedValue, "weekly"),
            (RecurrenceFrequency.monthly.storedValue, "monthly"),
            (RecurrenceFrequency.yearly.storedValue, "yearly"),
            (OccurrenceOutcome.confirmed.storedValue, "confirmed"),
            (OccurrenceOutcome.skipped.storedValue, "skipped"),
        ]
    )
    func storedRawValues(storedValue: String, expected: String) {
        #expect(storedValue == expected)
    }

    @Test("ADR-0012: every stored raw value reads back as its case", arguments: Enumeration.allCases)
    func rawValuesReadBack(enumeration: Enumeration) {
        #expect(enumeration.everyCaseReadsBack)
    }

    @Test(
        "ADR-0016: a raw value this version doesn't recognize reads as nil",
        arguments: Enumeration.allCases,
        ["transfer", "", "Expense"]
    )
    func unknownRawValue(enumeration: Enumeration, storedValue: String) {
        #expect(!enumeration.reads(storedValue))
    }

    @Test("ADR-0012: a model reads back from the store the day it was created with", arguments: DayProperty.allCases)
    func modelReadsBackDay(property: DayProperty) throws {
        let day = try #require(Day(yyyymmdd: 2024_02_29))
        let container = try ModelContainer.inMemory()

        let readBack: Day? =
            switch property {
            case .transactionDay: try Fixtures.stored(Fixtures.transaction(day: day), in: container).dayValue
            case .transactionRecurringOccurrenceDay:
                try Fixtures.stored(Fixtures.transaction(recurrence: (UUID(), day)), in: container)
                    .recurrence?.occurrenceDay
            case .repaymentDay:
                try Fixtures.stored(
                    Repayment(createdAt: Fixtures.createdAt, amount: Fixtures.money("5"), day: day),
                    in: container
                ).dayValue
            case .templateRevisionEffectiveDay:
                try Fixtures.stored(Fixtures.templateRevision(effectiveDay: day), in: container).effectiveDayValue
            case .templateRevisionStartDay:
                try Fixtures.stored(Fixtures.templateRevision(startDay: day), in: container).startDayValue
            case .templateRevisionEndDay:
                try Fixtures.stored(Fixtures.templateRevision(endDay: day), in: container).endDayValue
            case .occurrenceRecordDay:
                try Fixtures.stored(
                    OccurrenceRecord(
                        createdAt: Fixtures.createdAt,
                        templateID: UUID(),
                        occurrenceDay: day,
                        outcome: .skipped
                    ),
                    in: container
                ).occurrenceDayValue
            }

        #expect(readBack == day)
    }

    @Test("ADR-0012: a planned amount reads back from the store the month it was created with")
    func plannedAmountReadsBackMonth() throws {
        let month = try #require(Period(yyyymm: 2026_12))
        let container = try ModelContainer.inMemory()
        let planned = try PlannedAmount(
            createdAt: Fixtures.createdAt,
            fromMonth: month,
            amount: nil,
            currency: Fixtures.euro()
        )

        #expect(try Fixtures.stored(planned, in: container).fromMonthValue == month)
    }

    @Test(
        "ADR-0012: optional values read back from the store as they were created",
        arguments: OptionalProperty.allCases
    )
    func optionalValueReadsBack(property: OptionalProperty) throws {
        let container = try ModelContainer.inMemory()
        let templateID = UUID()

        let readsBack: Bool =
            switch property {
            case .accountSeedKey:
                try Fixtures.stored(Fixtures.account(), in: container).seedKey == "account.default"
            case .transactionSplitMode:
                try Fixtures.stored(Fixtures.transaction(split: (.byItem, Fixtures.money("10.00"))), in: container)
                    .splitModeValue == .byItem
            case .transactionRecurringTemplateID:
                try Fixtures.stored(Fixtures.transaction(recurrence: (templateID, Fixtures.day())), in: container)
                    .recurrence?.templateID == templateID
            }

        #expect(readsBack)
    }
}
