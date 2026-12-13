import SwiftUI

extension StartingBalancePage {
    struct CurrencySymbol: View {
        let text: String

        var body: some View {
            Text(verbatim: text)
                .font(.system(.title, design: .rounded, weight: .semibold))
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
        }
    }
}
