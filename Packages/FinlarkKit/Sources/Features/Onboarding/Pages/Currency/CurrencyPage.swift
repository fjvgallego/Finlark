import DesignSystem
import Domain
import SwiftUI

// ONB-001
struct CurrencyPage: View {
    let draft: OnboardingDraft
    let chooseCurrency: () -> Void
    let next: () -> Void

    var body: some View {
        CenteredPage {
            VStack(spacing: Spacing.extraLarge) {
                OnboardingHeading(
                    symbol: "globe",
                    title: Text("Which currency do you use?", bundle: .module),
                    message: Text("Every amount in Finlark uses it.", bundle: .module)
                )

                Button(action: chooseCurrency) {
                    HStack {
                        CurrencyLabel(currency: draft.currency)

                        Image(systemName: "chevron.up.chevron.down")
                            .font(.footnote.weight(.semibold))
                            .accessibilityHidden(true)
                    }
                    .padding(Spacing.large)
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .glassEffect(.regular.interactive(), in: .rect(cornerRadius: CornerRadius.large))
                .accessibilityHint(Text("Shows every currency.", bundle: .module))
                .accessibilityIdentifier("onboarding.currency")
            }
        } actions: {
            OnboardingButton(
                title: Text("Continue", bundle: .module),
                accessibilityIdentifier: "onboarding.continue",
                action: next
            )
        }
    }
}

#Preview("Light") {
    CurrencyPage(draft: OnboardingDraft(locale: Locale(identifier: "en_US")), chooseCurrency: {}, next: {})
        .brandScreen()
}

#Preview("Dark") {
    CurrencyPage(draft: OnboardingDraft(locale: Locale(identifier: "en_US")), chooseCurrency: {}, next: {})
        .brandScreen().preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    CurrencyPage(draft: OnboardingDraft(locale: Locale(identifier: "en_US")), chooseCurrency: {}, next: {})
        .brandScreen().dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    CurrencyPage(draft: OnboardingDraft(locale: Locale(identifier: "es_ES")), chooseCurrency: {}, next: {})
        .brandScreen().environment(\.locale, Locale(identifier: "es_ES"))
}
