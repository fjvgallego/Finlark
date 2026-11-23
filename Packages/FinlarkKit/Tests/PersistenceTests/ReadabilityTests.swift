import Domain
import Foundation
import Testing

@testable import Persistence

struct ReadabilityTests {
    enum Record: CaseIterable {
        case account
        case transaction
        case splitTransactionFromTemplate
        case share
        case splitItem
        case repayment
        case templateRevision
        case templateRevisionWithEndDay
        case occurrenceRecord
        case plannedAmount
        case clearedPlannedAmount

        func isReadable() throws -> Bool {
            switch self {
            case .account: try Fixtures.account().isReadable
            case .transaction: try Fixtures.transaction().isReadable
            case .splitTransactionFromTemplate: try Fixtures.splitTransactionFromTemplate().isReadable
            case .share: try Fixtures.share().isReadable
            case .splitItem: try Fixtures.splitItem().isReadable
            case .repayment: try Fixtures.repayment().isReadable
            case .templateRevision: try Fixtures.templateRevision().isReadable
            case .templateRevisionWithEndDay: try Fixtures.templateRevision(endDay: Fixtures.day()).isReadable
            case .occurrenceRecord: try Fixtures.occurrenceRecord().isReadable
            case .plannedAmount: try Fixtures.plannedAmount(amount: Fixtures.money("100")).isReadable
            case .clearedPlannedAmount: try Fixtures.plannedAmount(amount: nil).isReadable
            }
        }
    }

    // Each case damages one value that calculations need.
    enum Damage: CaseIterable {
        case accountCurrencyNeverSynced
        case transactionUnknownKind
        case transactionCurrencyNeverSynced
        case transactionDayNeverSynced
        case transactionDayNotInCalendar
        case shareUnknownCurrency
        case splitItemUnknownCurrency
        case repaymentUnknownCurrency
        case repaymentDayNeverSynced
        case templateRevisionUnknownKind
        case templateRevisionUnknownCurrency
        case templateRevisionUnknownFrequency
        case templateRevisionEffectiveDayNeverSynced
        case templateRevisionStartDayNotInCalendar
        case templateRevisionEndDayNotInCalendar
        case occurrenceRecordUnknownOutcome
        case occurrenceRecordDayNeverSynced
        case plannedAmountMonthNeverSynced
        case clearedPlannedAmountUnknownCurrency

        func damagedRecordIsReadable() throws -> Bool {
            switch self {
            case .accountCurrencyNeverSynced:
                let account = try Fixtures.account()
                account.currencyCode = ""
                return account.isReadable
            case .transactionUnknownKind:
                return try damagedTransactionIsReadable { $0.kind = "transfer" }
            case .transactionCurrencyNeverSynced:
                return try damagedTransactionIsReadable { $0.currencyCode = "" }
            case .transactionDayNeverSynced:
                return try damagedTransactionIsReadable { $0.day = 0 }
            case .transactionDayNotInCalendar:
                return try damagedTransactionIsReadable { $0.day = 2026_02_30 }
            case .shareUnknownCurrency:
                let share = try Fixtures.share()
                share.currencyCode = "XYZ"
                return share.isReadable
            case .splitItemUnknownCurrency:
                let item = try Fixtures.splitItem()
                item.currencyCode = "XYZ"
                return item.isReadable
            case .repaymentUnknownCurrency:
                let repayment = try Fixtures.repayment()
                repayment.currencyCode = "XYZ"
                return repayment.isReadable
            case .repaymentDayNeverSynced:
                let repayment = try Fixtures.repayment()
                repayment.day = 0
                return repayment.isReadable
            case .templateRevisionUnknownKind:
                return try damagedRevisionIsReadable { $0.kind = "transfer" }
            case .templateRevisionUnknownCurrency:
                return try damagedRevisionIsReadable { $0.currencyCode = "XYZ" }
            case .templateRevisionUnknownFrequency:
                return try damagedRevisionIsReadable { $0.frequency = "daily" }
            case .templateRevisionEffectiveDayNeverSynced:
                return try damagedRevisionIsReadable { $0.effectiveDay = 0 }
            case .templateRevisionStartDayNotInCalendar:
                return try damagedRevisionIsReadable { $0.startDay = 2026_02_30 }
            case .templateRevisionEndDayNotInCalendar:
                return try damagedRevisionIsReadable { $0.endDay = 2026_02_30 }
            case .occurrenceRecordUnknownOutcome:
                let record = try Fixtures.occurrenceRecord()
                record.outcome = "postponed"
                return record.isReadable
            case .occurrenceRecordDayNeverSynced:
                let record = try Fixtures.occurrenceRecord()
                record.occurrenceDay = 0
                return record.isReadable
            case .plannedAmountMonthNeverSynced:
                let planned = try Fixtures.plannedAmount(amount: Fixtures.money("100"))
                planned.fromMonth = 0
                return planned.isReadable
            case .clearedPlannedAmountUnknownCurrency:
                let planned = try Fixtures.plannedAmount(amount: nil)
                planned.currencyCode = "XYZ"
                return planned.isReadable
            }
        }

        private func damagedTransactionIsReadable(_ damage: (Transaction) -> Void) throws -> Bool {
            let transaction = try Fixtures.splitTransactionFromTemplate()
            damage(transaction)
            return transaction.isReadable
        }

        private func damagedRevisionIsReadable(_ damage: (TemplateRevision) -> Void) throws -> Bool {
            let revision = try Fixtures.templateRevision(endDay: Fixtures.day())
            damage(revision)
            return revision.isReadable
        }
    }

    enum PartialRecurrence: CaseIterable {
        case templateIDWithoutOccurrenceDay
        case occurrenceDayWithoutTemplateID
        case occurrenceDayNotInCalendar
    }

    @Test("ADR-0016: a record whose needed values can all be read is readable", arguments: Record.allCases)
    func readableRecord(record: Record) throws {
        #expect(try record.isReadable())
    }

    @Test("ADR-0016: a record with a needed value that can't be read is unreadable", arguments: Damage.allCases)
    func unreadableRecord(damage: Damage) throws {
        #expect(try !damage.damagedRecordIsReadable())
    }

    @Test("ADR-0016: a split with an unknown split mode stays readable and keeps the user's share")
    func unknownSplitMode() throws {
        let transaction = try Fixtures.splitTransactionFromTemplate()
        transaction.splitMode = "shares"

        #expect(transaction.isReadable)
        #expect(transaction.isSplit)
        #expect(transaction.splitModeValue == nil)
        #expect(try transaction.userShare == Fixtures.money("10.00"))
    }

    @Test(
        "ADR-0016: a transaction with only part of its link to a template stays readable, with no recurrence",
        arguments: PartialRecurrence.allCases
    )
    func partialRecurrence(partial: PartialRecurrence) throws {
        let transaction = try Fixtures.splitTransactionFromTemplate()
        switch partial {
        case .templateIDWithoutOccurrenceDay: transaction.recurringOccurrenceDay = nil
        case .occurrenceDayWithoutTemplateID: transaction.recurringTemplateID = nil
        case .occurrenceDayNotInCalendar: transaction.recurringOccurrenceDay = 2026_13_01
        }

        #expect(transaction.isReadable)
        #expect(transaction.recurrence == nil)
    }

    @Test("ADR-0016: a category of an unknown kind has no kind")
    func categoryUnknownKind() {
        let category = Fixtures.category()
        category.kind = "savings"

        #expect(category.kindValue == nil)
    }

    @Test("ADR-0012: a transaction that isn't split has no split mode or user share")
    func transactionNotSplit() throws {
        let transaction = try Fixtures.transaction()

        #expect(!transaction.isSplit)
        #expect(transaction.splitModeValue == nil)
        #expect(transaction.userShare == nil)
    }
}
