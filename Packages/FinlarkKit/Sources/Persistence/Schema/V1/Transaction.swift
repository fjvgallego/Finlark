import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    // ADR-0012: shares SwiftUI's name. Code that imports both writes Persistence.Transaction.
    @Model
    public final class Transaction {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        public internal(set) var kind = ""
        // The full amount paid.
        @Attribute(.allowsCloudEncryption) public internal(set) var amountMinor: Int64 = 0
        public internal(set) var currencyCode = ""
        public internal(set) var day = 0
        @Attribute(.allowsCloudEncryption) public internal(set) var note = ""
        // nil when the transaction isn't split.
        public internal(set) var splitMode: String?
        @Attribute(.allowsCloudEncryption) public internal(set) var userShareMinor: Int64 = 0
        // PLN-003: set when the transaction comes from a recurring template. Kept when the template is deleted.
        public internal(set) var recurringTemplateID: UUID?
        public internal(set) var recurringOccurrenceDay: Int?

        public internal(set) var account: Account?
        public internal(set) var category: Category?
        // SPL-011: deleting the transaction deletes its split.
        @Relationship(deleteRule: .cascade, inverse: \Share.transaction)
        public internal(set) var shares: [Share]?
        @Relationship(deleteRule: .cascade, inverse: \SplitItem.transaction)
        public internal(set) var splitItems: [SplitItem]?

        // ADR-0012: a split's mode and user share are set together, and so are a template ID and its occurrence day.
        init(
            id: UUID = UUID(),
            createdAt: Date,
            kind: TransactionKind,
            amount: Money,
            day: Day,
            note: String,
            split: (mode: SplitMode, userShare: Money)?,
            recurrence: (templateID: UUID, occurrenceDay: Day)?
        ) throws(MoneyError) {
            // Both amounts are stored with one currency code.
            if let split, split.userShare.currency != amount.currency {
                throw .currencyMismatch
            }
            self.id = id
            self.createdAt = createdAt
            self.kind = kind.storedValue
            self.amountMinor = try amount.minorUnits()
            self.currencyCode = amount.currency.code
            self.day = day.yyyymmdd
            self.note = note
            self.splitMode = split?.mode.storedValue
            self.userShareMinor = try split?.userShare.minorUnits() ?? 0
            self.recurringTemplateID = recurrence?.templateID
            self.recurringOccurrenceDay = recurrence?.occurrenceDay.yyyymmdd
        }
    }
}

public typealias Transaction = SchemaV1.Transaction

extension SchemaV1.Transaction {
    public var kindValue: TransactionKind? {
        TransactionKind(storedValue: kind)
    }

    public var amount: Money? {
        Money(storedMinorUnits: amountMinor, currencyCode: currencyCode)
    }

    public var dayValue: Day? {
        Day(yyyymmdd: day)
    }

    public var isSplit: Bool {
        splitMode != nil
    }

    // nil when the transaction isn't split, or when its split mode is unknown. ADR-0016: a split with an unknown mode
    // still counts, by its stored amounts.
    public var splitModeValue: SplitMode? {
        guard let splitMode else {
            return nil
        }
        return SplitMode(storedValue: splitMode)
    }

    // nil when the transaction isn't split, or when its currency can't be read: check isReadable first.
    public var userShare: Money? {
        guard isSplit else {
            return nil
        }
        return Money(storedMinorUnits: userShareMinor, currencyCode: currencyCode)
    }

    // nil when the transaction doesn't come from a recurring template. ADR-0016: half a link, or an occurrence day that
    // can't be read, also reads as nil, so the transaction counts as variable spending.
    public var recurrence: (templateID: UUID, occurrenceDay: Day)? {
        guard let recurringTemplateID, let recurringOccurrenceDay, let day = Day(yyyymmdd: recurringOccurrenceDay)
        else {
            return nil
        }
        return (recurringTemplateID, day)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        kindValue != nil && amount != nil && dayValue != nil
    }
}
