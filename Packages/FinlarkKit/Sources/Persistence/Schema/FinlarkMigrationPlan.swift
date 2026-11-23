import SwiftData

// NFR-010: versioned from v1.0 on. Each new schema version adds itself and its stage here.
public enum FinlarkMigrationPlan {}

nonisolated extension FinlarkMigrationPlan: SchemaMigrationPlan {
    public static var schemas: [any VersionedSchema.Type] {
        [SchemaV1.self]
    }

    public static var stages: [MigrationStage] {
        []
    }
}
