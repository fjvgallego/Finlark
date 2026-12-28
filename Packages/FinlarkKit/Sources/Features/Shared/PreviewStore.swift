#if DEBUG
    import Domain
    import Foundation
    import Persistence
    import SwiftData
    import SwiftUI

    // An in-memory store for previews, set up as the app sets up the real one.
    struct PreviewStore<Content: View>: View {
        private let container: ModelContainer?
        private let content: Content
        @State private var router = Router()

        init(isOnboardingComplete: Bool = false, @ViewBuilder content: () -> Content) {
            let container = try? ModelContainer(
                for: Schema(versionedSchema: SchemaV1.self),
                migrationPlan: FinlarkMigrationPlan.self,
                configurations: ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
            )
            if isOnboardingComplete, let container {
                let balance = Money(minorUnits: 125_000, currency: Currency.suggested(for: .current))
                try? CompleteOnboarding(context: container.mainContext)(startingBalance: balance, at: .now)
            }
            self.container = container
            self.content = content()
        }

        var body: some View {
            if let container {
                content
                    .modelContainer(container)
                    .environment(\.completeOnboarding, CompleteOnboarding(context: container.mainContext))
                    .environment(router)
            } else {
                Text(verbatim: "The preview store couldn't be created.")
            }
        }
    }
#endif
