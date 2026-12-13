import DesignSystem
import Domain
import SwiftUI

extension CurrencyPage {
    // The currency's symbol, name and code.
    struct CurrencyLabel: View {
        let currency: Currency

        @Environment(\.locale) private var locale
        @ScaledMetric private var symbolSize: CGFloat = 44

        var body: some View {
            HStack(spacing: Spacing.medium) {
                Text(verbatim: currency.symbol(in: locale))
                    .font(.system(.title2, design: .rounded, weight: .bold))
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .frame(width: symbolSize, height: symbolSize)
                    .background(.tint.opacity(0.14), in: .rect(cornerRadius: CornerRadius.small, style: .continuous))
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: Spacing.hairline) {
                    Text(verbatim: currency.localizedName(in: locale))
                        .font(.headline)

                    Text(verbatim: currency.code)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .accessibilityElement(children: .combine)
        }
    }
}
