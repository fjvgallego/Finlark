import SwiftData

// ADR-0016: the v1.0 schema grows slice by slice and can change freely until 1.0 ships. After that, a new version only
// adds entities and properties (ADR-0002).
public enum SchemaV1 {}

nonisolated extension SchemaV1: VersionedSchema {
    public static let versionIdentifier = Schema.Version(1, 0, 0)

    public static var models: [any PersistentModel.Type] {
        [
            Account.self,
            Category.self,
        ]
    }
}
