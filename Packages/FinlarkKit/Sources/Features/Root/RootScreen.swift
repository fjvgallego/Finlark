import Persistence
import SwiftData
import SwiftUI

// Onboarding until an account exists, then what onboarding saved. FIN-22 replaces the summary with the tab bar.
public struct RootScreen: View {
    @Query private var accounts: [Account]

    public init() {}

    public var body: some View {
        Group {
            if let account = accounts.first {
                SetupSummaryScreen(account: account)
                    .transition(.opacity)
            } else {
                OnboardingScreen()
            }
        }
        .animation(.smooth(duration: 0.4), value: accounts.isEmpty)
    }
}

#if DEBUG
    #Preview("Light") {
        PreviewStore { RootScreen() }
    }

    #Preview("Dark") {
        PreviewStore { RootScreen() }.preferredColorScheme(.dark)
    }

    #Preview("Accessibility size") {
        PreviewStore { RootScreen() }.dynamicTypeSize(.accessibility3)
    }

    #Preview("Spanish") {
        PreviewStore { RootScreen() }.environment(\.locale, Locale(identifier: "es"))
    }
#endif
