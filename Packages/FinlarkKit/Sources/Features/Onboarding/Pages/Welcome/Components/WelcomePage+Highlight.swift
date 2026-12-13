import DesignSystem
import SwiftUI

extension WelcomePage {
    struct Highlight: View {
        let symbol: String
        let title: Text
        let message: Text

        @Environment(\.dynamicTypeSize) private var dynamicTypeSize

        var body: some View {
            HStack(alignment: .firstTextBaseline, spacing: Spacing.medium) {
                if !dynamicTypeSize.isAccessibilitySize {
                    Image(systemName: symbol)
                        .font(.title2)
                        .frame(minWidth: Spacing.huge)
                        .accessibilityHidden(true)
                }

                VStack(alignment: .leading, spacing: Spacing.hairline) {
                    title.font(.headline)

                    message
                        .font(.subheadline)
                        .opacity(0.8)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .accessibilityElement(children: .combine)
        }
    }
}
