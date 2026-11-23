import SwiftData

// ADR-0012: the v1.0 schema. Once its CloudKit schema is in production, names and types here never change, and a new
// version only adds entities and properties (ADR-0002).
public enum SchemaV1 {}

nonisolated extension SchemaV1: VersionedSchema {
    public static let versionIdentifier = Schema.Version(1, 0, 0)

    public static var models: [any PersistentModel.Type] {
        [
            Account.self,
            Category.self,
            Transaction.self,
            Share.self,
            SplitItem.self,
            Repayment.self,
            Person.self,
            RecurringTemplate.self,
            TemplateRevision.self,
            OccurrenceRecord.self,
            PlannedAmount.self,
        ]
    }
}
