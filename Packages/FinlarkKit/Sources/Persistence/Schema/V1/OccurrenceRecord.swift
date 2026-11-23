import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    // ADR-0004: keyed by templateID and occurrenceDay. templateID is stored as well as the relationship, because the
    // record can sync before its template.
    @Model
    public final class OccurrenceRecord {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        public internal(set) var templateID = UUID()
        public internal(set) var occurrenceDay = 0
        public internal(set) var outcome = ""

        public internal(set) var template: RecurringTemplate?

        init(id: UUID = UUID(), createdAt: Date, templateID: UUID, occurrenceDay: Day, outcome: OccurrenceOutcome) {
            self.id = id
            self.createdAt = createdAt
            self.templateID = templateID
            self.occurrenceDay = occurrenceDay.yyyymmdd
            self.outcome = outcome.storedValue
        }
    }
}

public typealias OccurrenceRecord = SchemaV1.OccurrenceRecord

extension SchemaV1.OccurrenceRecord {
    public var occurrenceDayValue: Day? {
        Day(yyyymmdd: occurrenceDay)
    }

    public var outcomeValue: OccurrenceOutcome? {
        OccurrenceOutcome(storedValue: outcome)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        occurrenceDayValue != nil && outcomeValue != nil
    }
}
