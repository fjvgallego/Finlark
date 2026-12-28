import SwiftUI

// A symbol in its color, darker in light mode, on a pale tint of that color, in a rounded square, as categories and
// settings show them. It grows with the text up to the largest standard size, and no further. It's decoration: the
// text next to it names what it stands for, so VoiceOver skips it.
public struct SoftIcon: View {
    private let systemName: String
    private let color: PaletteColor
    private let size: CGFloat

    public init(systemName: String, color: PaletteColor, size: CGFloat = 36) {
        self.systemName = systemName
        self.color = color
        self.size = size
    }

    public var body: some View {
        // The tile scales its size with @ScaledMetric, which reads the text size where it's declared, so the limit
        // has to be set out here.
        Tile(systemName: systemName, color: color, size: size)
            .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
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
