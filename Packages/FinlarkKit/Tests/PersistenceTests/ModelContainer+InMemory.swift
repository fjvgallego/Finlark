import SwiftData

@testable import Persistence

extension ModelContainer {
    // ADR-0007: the real schema on a store that's never written to disk or synced.
    static func inMemory() throws -> ModelContainer {
        try ModelContainer(
            for: Schema(versionedSchema: SchemaV1.self),
            migrationPlan: FinlarkMigrationPlan.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        )
    }
}
