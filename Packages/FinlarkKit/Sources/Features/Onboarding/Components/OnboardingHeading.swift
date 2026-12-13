import DesignSystem
import SwiftUI

// A step's symbol, title and explanation.
struct OnboardingHeading: View {
    let symbol: String
    let title: Text
    let message: Text

    var body: some View {
        VStack(spacing: Spacing.medium) {
            Image(systemName: symbol)
                .font(.largeTitle)
                .imageScale(.large)
                .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
                .accessibilityHidden(true)

            title
                .font(.title.bold())
                .accessibilityAddTraits(.isHeader)

            message
                .font(.subheadline)
                .opacity(0.8)
        }
        .multilineTextAlignment(.center)
    }
}

#Preview("Light") {
    OnboardingHeading(symbol: "globe", title: Text(verbatim: "Title"), message: Text(verbatim: "Message"))
        .brandScreen()
}

#Preview("Dark") {
    OnboardingHeading(symbol: "globe", title: Text(verbatim: "Title"), message: Text(verbatim: "Message"))
        .brandScreen().preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    OnboardingHeading(symbol: "globe", title: Text(verbatim: "Title"), message: Text(verbatim: "Message"))
        .brandScreen().dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    OnboardingHeading(symbol: "globe", title: Text(verbatim: "Título"), message: Text(verbatim: "Mensaje"))
        .brandScreen().environment(\.locale, Locale(identifier: "es"))
}
