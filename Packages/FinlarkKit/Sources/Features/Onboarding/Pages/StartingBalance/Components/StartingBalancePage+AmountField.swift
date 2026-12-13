import DesignSystem
import Domain
import SwiftUI

extension StartingBalancePage {
    // The amount, typed with the decimal pad, with a minus sign in front when it's overdrawn.
    struct AmountField: View {
        @Bindable var draft: OnboardingDraft
        let isFocused: FocusState<Bool>.Binding

        @Environment(\.locale) private var locale

        var body: some View {
            HStack(alignment: .firstTextBaseline, spacing: Spacing.extraSmall) {
                if draft.isOverdrawn {
                    Text(verbatim: "−").accessibilityHidden(true)
                }

                if draft.currency.isSymbolLeading(in: locale) {
                    CurrencySymbol(text: draft.currency.symbol(in: locale))
                }

                TextField(text: $draft.balanceText, prompt: Text(verbatim: "0")) {
                    Text("Starting balance", bundle: .module)
                }
                .keyboardType(.decimalPad)
                .focused(isFocused)
                .fixedSize()
                .accessibilityValue(AccessibleAmount(draft: draft).text)
                .accessibilityIdentifier("onboarding.startingBalance")

                if !draft.currency.isSymbolLeading(in: locale) {
                    CurrencySymbol(text: draft.currency.symbol(in: locale))
                }
            }
            .font(.system(.largeTitle, design: .rounded, weight: .bold))
            .monospacedDigit()
            .onChange(of: draft.balanceText) {
                draft.sanitizeBalanceText()
            }
        }
    }
}

private struct AccessibleAmount {
    let draft: OnboardingDraft

    var text: Text {
        if let balance = draft.startingBalance {
            Text(balance.amount, format: .currency(code: balance.currency.code))
        } else {
            Text(verbatim: draft.balanceText)
        }
    }
}
