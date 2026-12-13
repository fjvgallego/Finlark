import SwiftUI

// A step's main action, full width. Clear glass, because a prominent button in the gradient's blue would disappear.
struct OnboardingButton: View {
    let title: Text
    let accessibilityIdentifier: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            title.frame(maxWidth: .infinity)
        }
        .buttonStyle(.glass)
        .controlSize(.large)
        .fontWeight(.semibold)
        .accessibilityIdentifier(accessibilityIdentifier)
    }
}

#Preview("Light") {
    OnboardingButton(title: Text(verbatim: "Continue"), accessibilityIdentifier: "preview") {}.padding()
}

#Preview("Dark") {
    OnboardingButton(title: Text(verbatim: "Continue"), accessibilityIdentifier: "preview") {}.padding()
        .preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    OnboardingButton(title: Text(verbatim: "Continue"), accessibilityIdentifier: "preview") {}.padding()
        .dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    OnboardingButton(title: Text(verbatim: "Continuar"), accessibilityIdentifier: "preview") {}.padding()
        .environment(\.locale, Locale(identifier: "es"))
}
