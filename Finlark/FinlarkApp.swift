import Features
import Persistence
import SwiftData
import SwiftUI
import os

@main
struct FinlarkApp: App {
    private let container: ModelContainer?
    private let completeOnboarding: CompleteOnboarding?

    private static let logger = Logger(subsystem: "com.fjvgallego.Finlark", category: "Store")

    init() {
        let container = Self.makeContainer()
        self.container = container
        self.completeOnboarding = if let container { CompleteOnboarding(context: container.mainContext) } else { nil }
    }

    var body: some Scene {
        WindowGroup {
            if let container, let completeOnboarding {
                RootScreen()
                    .modelContainer(container)
                    .environment(\.completeOnboarding, completeOnboarding)
            } else {
                StoreUnavailableScreen()
            }
        }
    }

    // The store sits at SwiftData's default location and doesn't sync yet. FIN-20 moves it to the App Group container
    // and turns on CloudKit (ADR-0009). Nothing has shipped, so no data needs moving.
    private static func makeContainer() -> ModelContainer? {
        do {
            return try ModelContainer(
                for: Schema(versionedSchema: SchemaV1.self),
                migrationPlan: FinlarkMigrationPlan.self,
                configurations: ModelConfiguration(isStoredInMemoryOnly: usesInMemoryStore, cloudKitDatabase: .none)
            )
        } catch {
            logger.error("The store couldn't be opened: \(error, privacy: .private)")
            return nil
        }
    }

    // ADR-0007: UI tests launch the app on an empty in-memory store. Release builds never do.
    private static var usesInMemoryStore: Bool {
        #if DEBUG
            ProcessInfo.processInfo.arguments.contains("-inMemoryStore")
        #else
            false
        #endif
    }
}
