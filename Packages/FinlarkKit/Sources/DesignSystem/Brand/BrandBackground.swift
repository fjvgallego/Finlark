import SwiftUI

// The brand gradient that onboarding, the lock screen and the app icon share. The same in light and dark.
public struct BrandBackground: View {
    public init() {}

    public var body: some View {
        LinearGradient(
            colors: [
                BrandColor.primary,
                BrandColor.primary.mix(with: BrandColor.secondary, by: 0.4).mix(with: .black, by: 0.2),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

extension View {
    // White content with glass controls on the brand gradient.
    public func brandScreen() -> some View {
        self
            .foregroundStyle(.white)
            .tint(.white)
            .background { BrandBackground() }
            .environment(\.colorScheme, .dark)
    }
}

#Preview("Light") {
    Text(verbatim: "Finlark").brandScreen()
}

#Preview("Dark") {
    Text(verbatim: "Finlark").brandScreen().preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    Text(verbatim: "Finlark").brandScreen().dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    Text(verbatim: "Finlark").brandScreen().environment(\.locale, Locale(identifier: "es"))
}
