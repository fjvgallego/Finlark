import Domain
import Persistence
import SwiftData
import SwiftUI

// Temporary: what onboarding saved, until the tab bar and Home exist (FIN-22).
struct SetupSummaryScreen: View {
    let account: Account

    @Query(sort: \Persistence.Category.name) private var categories: [Persistence.Category]
    @Environment(\.locale) private var locale

    var body: some View {
        NavigationStack {
            List {
                Section {
                    LabeledContent {
                        Text(verbatim: account.name)
                    } label: {
                        Text("Name", bundle: .module)
                    }

                    LabeledContent {
                        Text(verbatim: account.currencyCode)
                    } label: {
                        Text("Currency", bundle: .module)
                    }

                    LabeledContent {
                        StartingBalanceText(account: account)
                    } label: {
                        Text("Starting balance", bundle: .module)
                    }
                } header: {
                    Text("Account", bundle: .module)
                }

                Section {
                    ForEach(categories.filter { $0.kindValue == .expense }) { CategoryRow(category: $0) }
                } header: {
                    Text("Expense categories", bundle: .module)
                }

                Section {
                    ForEach(categories.filter { $0.kindValue == .income }) { CategoryRow(category: $0) }
                } header: {
                    Text("Income categories", bundle: .module)
                }
            }
            .navigationTitle(Text("Your Setup", bundle: .module))
            .accessibilityIdentifier("setupSummary")
        }
    }
}

#if DEBUG
    #Preview("Light") {
        PreviewStore(isOnboardingComplete: true) { RootScreen() }
    }

    #Preview("Dark") {
        PreviewStore(isOnboardingComplete: true) { RootScreen() }.preferredColorScheme(.dark)
    }

    #Preview("Accessibility size") {
        PreviewStore(isOnboardingComplete: true) { RootScreen() }.dynamicTypeSize(.accessibility3)
    }

    #Preview("Spanish") {
        PreviewStore(isOnboardingComplete: true) { RootScreen() }.environment(\.locale, Locale(identifier: "es"))
    }
#endif
