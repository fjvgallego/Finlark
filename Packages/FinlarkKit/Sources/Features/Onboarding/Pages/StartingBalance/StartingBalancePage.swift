import DesignSystem
import Domain
import SwiftUI

// ONB-002
struct StartingBalancePage: View {
    @Bindable var draft: OnboardingDraft
    // The screen owns the focus, so it can hide the keyboard when the user leaves the page.
    let isAmountFocused: FocusState<Bool>.Binding
    let finish: () -> Void

    var body: some View {
        CenteredPage {
            VStack(spacing: Spacing.extraLarge) {
                OnboardingHeading(
                    symbol: "banknote.fill",
                    title: Text("How much is in your account now?", bundle: .module),
                    message: Text(
                        "Leave it empty to start from zero. You can correct it later in Settings.",
                        bundle: .module
                    )
                )

                AmountField(draft: draft, isFocused: isAmountFocused)

                Toggle(isOn: $draft.isOverdrawn) {
                    VStack(alignment: .leading, spacing: Spacing.hairline) {
                        Text("Overdrawn", bundle: .module)

                        Text("The account is below zero", bundle: .module)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
                .tint(PaletteColor.green.color)
                .padding(Spacing.large)
                .glassEffect(.regular, in: .rect(cornerRadius: CornerRadius.medium))
                .accessibilityIdentifier("onboarding.overdrawn")
            }
        } actions: {
            OnboardingButton(
                title: Text("Done", bundle: .module),
                accessibilityIdentifier: "onboarding.done",
                action: finish
            )
        }
        .onAppear { isAmountFocused.wrappedValue = true }
    }
}

#Preview("Light") {
    @Previewable @FocusState var isAmountFocused: Bool

    StartingBalancePage(
        draft: OnboardingDraft(locale: Locale(identifier: "en_US")),
        isAmountFocused: $isAmountFocused,
        finish: {}
    )
    .brandScreen()
}

#Preview("Dark") {
    @Previewable @FocusState var isAmountFocused: Bool

    StartingBalancePage(
        draft: OnboardingDraft(locale: Locale(identifier: "en_US")),
        isAmountFocused: $isAmountFocused,
        finish: {}
    )
    .brandScreen()
    .preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    @Previewable @FocusState var isAmountFocused: Bool

    StartingBalancePage(
        draft: OnboardingDraft(locale: Locale(identifier: "en_US")),
        isAmountFocused: $isAmountFocused,
        finish: {}
    )
    .brandScreen()
    .dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    @Previewable @FocusState var isAmountFocused: Bool

    StartingBalancePage(
        draft: OnboardingDraft(locale: Locale(identifier: "es_ES")),
        isAmountFocused: $isAmountFocused,
        finish: {}
    )
    .brandScreen()
    .environment(\.locale, Locale(identifier: "es_ES"))
}
