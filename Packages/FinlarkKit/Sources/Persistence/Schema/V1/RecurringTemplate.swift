import Foundation
import SwiftData

extension SchemaV1 {
    // ADR-0012: only the template's identity. Its values are in its revisions.
    @Model
    public final class RecurringTemplate {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast

        @Relationship(deleteRule: .cascade, inverse: \TemplateRevision.template)
        public internal(set) var revisions: [TemplateRevision]?
        @Relationship(deleteRule: .cascade, inverse: \OccurrenceRecord.template)
        public internal(set) var occurrenceRecords: [OccurrenceRecord]?

        init(id: UUID = UUID(), createdAt: Date) {
            self.id = id
            self.createdAt = createdAt
        }
    }
}

public typealias RecurringTemplate = SchemaV1.RecurringTemplate
