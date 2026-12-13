import DesignSystem
import SwiftUI

struct WelcomePage: View {
    let next: () -> Void

    var body: some View {
        CenteredPage {
            VStack(spacing: Spacing.huge) {
                Wordmark()

                VStack(alignment: .leading, spacing: Spacing.large) {
                    Highlight(
                        symbol: "chart.pie.fill",
                        title: Text("What you spend", bundle: .module),
                        message: Text(
                            "See where your money goes, category by category, month by month.",
                            bundle: .module
                        )
                    )

                    Highlight(
                        symbol: "calendar",
                        title: Text("Your monthly plan", bundle: .module),
                        message: Text("Set what you expect to spend and see whether you're on track.", bundle: .module)
                    )

                    Highlight(
                        symbol: "lock.shield.fill",
                        title: Text("Yours alone", bundle: .module),
                        message: Text(
                            "Your data stays on your iPhone and in your iCloud. No sign-up, no tracking.",
                            bundle: .module
                        )
                    )
                }
            }
        } actions: {
            OnboardingButton(
                title: Text("Get Started", bundle: .module),
                accessibilityIdentifier: "onboarding.getStarted",
                action: next
            )
        }
    }
}

#Preview("Light") {
    WelcomePage {}.brandScreen()
}

#Preview("Dark") {
    WelcomePage {}.brandScreen().preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    WelcomePage {}.brandScreen().dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    WelcomePage {}.brandScreen().environment(\.locale, Locale(identifier: "es"))
}
