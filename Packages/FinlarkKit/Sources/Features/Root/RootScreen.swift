import Persistence
import SwiftData
import SwiftUI

// Onboarding until an account exists, then the tab bar.
public struct RootScreen: View {
    @Query private var accounts: [Account]

    public init() {}

    public var body: some View {
        Group {
            if accounts.isEmpty {
                OnboardingScreen()
            } else {
                AppShellScreen()
                    .transition(.opacity)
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
