import DesignSystem
import Domain
import SwiftUI

extension CurrencyPickerSheet {
    public struct Row: View {
        let currency: Currency
        let isSelected: (Currency) -> Bool
        let pick: (Currency) -> Void

        @Environment(\.locale) private var locale

        var body: some View {
            Button {
                pick(currency)
            } label: {
                HStack(spacing: Spacing.medium) {
                    VStack(alignment: .leading, spacing: Spacing.hairline) {
                        Text(verbatim: currency.localizedName(in: locale))

                        Text(verbatim: "\(currency.code) · \(currency.symbol(in: locale))")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    if isSelected(currency) {
                        Image(systemName: "checkmark")
                            .fontWeight(.semibold)
                            .foregroundStyle(.tint)
                            .accessibilityHidden(true)
                    }
                }
                .contentShape(.rect)
            }
            .tint(.primary)
            .accessibilityAddTraits(isSelected(currency) ? .isSelected : [])
            .accessibilityIdentifier("currency.\(currency.code)")
        }
    }
}
