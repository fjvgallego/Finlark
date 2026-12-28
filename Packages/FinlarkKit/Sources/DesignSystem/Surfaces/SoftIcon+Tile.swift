import SwiftUI

extension SoftIcon {
    struct Tile: View {
        private let systemName: String
        private let color: PaletteColor
        @ScaledMetric private var size: CGFloat
        @Environment(\.colorScheme) private var colorScheme

        init(systemName: String, color: PaletteColor, size: CGFloat) {
            self.systemName = systemName
            self.color = color
            _size = ScaledMetric(wrappedValue: size)
        }

        var body: some View {
            Image(systemName: systemName)
                .font(.system(size: size * 0.44, weight: .semibold))
                .foregroundStyle(symbolColor)
                .frame(width: size, height: size)
                .background(color.color.opacity(0.16), in: .rect(cornerRadius: size * 0.3, style: .continuous))
                // The tint is laid on the system background rather than on whatever is behind the icon, such as the
                // tinted backdrop, so the symbol's contrast is the same everywhere.
                .background(.background, in: .rect(cornerRadius: size * 0.3, style: .continuous))
        }

        // NFR-003: in light mode most palette colors fall under WCAG's 3:1 for non-text contrast on their own tint.
        // A quarter of black brings every one above it, and dark mode already passes.
        private var symbolColor: Color {
            colorScheme == .light ? color.color.mix(with: .black, by: 0.25, in: .device) : color.color
        }
    }
}
