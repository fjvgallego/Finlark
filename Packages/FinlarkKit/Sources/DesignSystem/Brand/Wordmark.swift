import SwiftUI

// The bird and the name. The bird is decoration and stops growing past the largest standard text size.
public struct Wordmark: View {
    public init() {}

    public var body: some View {
        VStack(spacing: Spacing.medium) {
            Image(systemName: "bird.fill")
                .font(.system(.largeTitle, weight: .semibold))
                .imageScale(.large)
                .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
                .accessibilityHidden(true)

            Text(verbatim: "Finlark")
                .font(.system(.largeTitle, design: .rounded, weight: .bold))
                .accessibilityAddTraits(.isHeader)
        }
    }
}

#Preview("Light") {
    Wordmark().brandScreen()
}

#Preview("Dark") {
    Wordmark().brandScreen().preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    Wordmark().brandScreen().dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    Wordmark().brandScreen().environment(\.locale, Locale(identifier: "es"))
}
