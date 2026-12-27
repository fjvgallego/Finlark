import Features
import Persistence
import SwiftData
import SwiftUI
import os

@main
struct FinlarkApp: App {
    private let container: ModelContainer?
    private let completeOnboarding: CompleteOnboarding?
    // The app target owns the router, because it turns notification taps into routes (ADR-0008).
    @State private var router = Router()

    private static let logger = Logger(subsystem: "com.fjvgallego.Finlark", category: "Store")
    private static let appGroup = "group.com.fjvgallego.Finlark"
    private static let cloudKitContainer = "iCloud.com.fjvgallego.Finlark"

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
                    .environment(router)
            } else {
                StoreUnavailableScreen()
            }
        }
    }

    private static func makeContainer() -> ModelContainer? {
        guard let configuration = makeConfiguration() else { return nil }
        do {
            return try ModelContainer(
                for: Schema(versionedSchema: SchemaV1.self),
                migrationPlan: FinlarkMigrationPlan.self,
                configurations: configuration
            )
        } catch {
            logger.error("The store couldn't be opened: \(error, privacy: .private)")
            return nil
        }
    }

    // ADR-0009, SYN-001: the store lives in the App Group container and syncs to the CloudKit private database.
    // ADR-0018: both are named here.
    private static func makeConfiguration() -> ModelConfiguration? {
        if usesInMemoryStore {
            return ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        }
        // ADR-0009: the store is never created outside the App Group container, so it never has to move.
        guard FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: appGroup) != nil else {
            logger.error("The App Group container isn't available")
            return nil
        }
        return ModelConfiguration(groupContainer: .identifier(appGroup), cloudKitDatabase: .private(cloudKitContainer))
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
