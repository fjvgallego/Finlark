import SwiftUI

// A symbol in its color on a pale tint of that color, in a rounded square, as categories and settings show them. It
// grows with the text. It's decoration: the text next to it names what it stands for, so VoiceOver skips it.
public struct SoftIcon: View {
    private let systemName: String
    private let color: PaletteColor
    @ScaledMetric private var size: CGFloat

    public init(systemName: String, color: PaletteColor, size: CGFloat = 36) {
        self.systemName = systemName
        self.color = color
        _size = ScaledMetric(wrappedValue: size)
    }

    public var body: some View {
        Image(systemName: systemName)
            .font(.system(size: size * 0.44, weight: .semibold))
            .foregroundStyle(color.color)
            .frame(width: size, height: size)
            .background(color.color.opacity(0.16), in: .rect(cornerRadius: size * 0.3, style: .continuous))
            .accessibilityHidden(true)
    }
}

#Preview("Light") {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: Spacing.medium) {
        ForEach(PaletteColor.allCases, id: \.self) { color in
            SoftIcon(systemName: "cart.fill", color: color)
        }

        SoftIcon(systemName: "tram.fill", color: .blue, size: 22)

        SoftIcon(systemName: "tram.fill", color: .blue, size: 72)
    }
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
}

#Preview("Dark") {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: Spacing.medium) {
        ForEach(PaletteColor.allCases, id: \.self) { color in
            SoftIcon(systemName: "cart.fill", color: color)
        }

        SoftIcon(systemName: "tram.fill", color: .blue, size: 22)

        SoftIcon(systemName: "tram.fill", color: .blue, size: 72)
    }
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
    .preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: Spacing.medium) {
        ForEach(PaletteColor.allCases, id: \.self) { color in
            SoftIcon(systemName: "cart.fill", color: color)
        }

        SoftIcon(systemName: "tram.fill", color: .blue, size: 22)

        SoftIcon(systemName: "tram.fill", color: .blue, size: 72)
    }
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
    .dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: Spacing.medium) {
        ForEach(PaletteColor.allCases, id: \.self) { color in
            SoftIcon(systemName: "cart.fill", color: color)
        }

        SoftIcon(systemName: "tram.fill", color: .blue, size: 22)

        SoftIcon(systemName: "tram.fill", color: .blue, size: 72)
    }
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
    .environment(\.locale, Locale(identifier: "es"))
}
