import DesignSystem
import Persistence
import SwiftUI

extension SetupSummaryScreen {
    struct CategoryRow: View {
        let category: Persistence.Category

        @ScaledMetric private var iconSize: CGFloat = 32

        var body: some View {
            HStack(spacing: Spacing.medium) {
                Image(systemName: category.symbol)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(color)
                    .frame(width: iconSize, height: iconSize)
                    .background(color.opacity(0.16), in: .rect(cornerRadius: CornerRadius.extraSmall))
                    .accessibilityHidden(true)

                Text(verbatim: category.name)
            }
        }

        private var color: Color {
            category.colorValue?.paletteColor.color ?? PaletteColor.gray.color
        }
    }
}
