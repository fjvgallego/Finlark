import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    // REC-005: a recurring template's values from effectiveDay on.
    @Model
    public final class TemplateRevision {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        public internal(set) var effectiveDay = 0
        public internal(set) var kind = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var amountMinor: Int64 = 0
        public internal(set) var currencyCode = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var note = ""
        public internal(set) var frequency = ""
        public internal(set) var startDay = 0
        // nil when the template doesn't end.
        public internal(set) var endDay: Int?
        public internal(set) var isPaused = false

        public internal(set) var template: RecurringTemplate?
        public internal(set) var category: Category?

        init(
            id: UUID = UUID(),
            createdAt: Date,
            effectiveDay: Day,
            kind: TransactionKind,
            amount: Money,
            note: String,
            frequency: RecurrenceFrequency,
            startDay: Day,
            endDay: Day?,
            isPaused: Bool
        ) throws(MoneyError) {
            self.id = id
            self.createdAt = createdAt
            self.effectiveDay = effectiveDay.yyyymmdd
            self.kind = kind.storedValue
            self.amountMinor = try amount.minorUnits()
            self.currencyCode = amount.currency.code
            self.note = note
            self.frequency = frequency.storedValue
            self.startDay = startDay.yyyymmdd
            self.endDay = endDay?.yyyymmdd
            self.isPaused = isPaused
        }
    }
}

public typealias TemplateRevision = SchemaV1.TemplateRevision

extension SchemaV1.TemplateRevision {
    public var effectiveDayValue: Day? {
        Day(yyyymmdd: effectiveDay)
    }

    public var kindValue: TransactionKind? {
        TransactionKind(storedValue: kind)
    }

    public var amount: Money? {
        Money(storedMinorUnits: amountMinor, currencyCode: currencyCode)
    }

    public var frequencyValue: RecurrenceFrequency? {
        RecurrenceFrequency(storedValue: frequency)
    }

    public var startDayValue: Day? {
        Day(yyyymmdd: startDay)
    }

    // nil when the template doesn't end, or when its end day can't be read: check isReadable first.
    public var endDayValue: Day? {
        guard let endDay else {
            return nil
        }
        return Day(yyyymmdd: endDay)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        effectiveDayValue != nil && kindValue != nil && amount != nil && frequencyValue != nil && startDayValue != nil
            && (endDay == nil || endDayValue != nil)
    }
}
