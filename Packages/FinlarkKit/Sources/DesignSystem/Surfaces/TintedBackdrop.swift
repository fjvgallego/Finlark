import SwiftUI

// Marsh's backdrop: a light wash of the brand colors that fades into the system background, so glass tiles on it pick
// up a tint. Every screen has it except onboarding and the lock screen, which use the brand gradient.
struct TintedBackdrop: View {
    var body: some View {
        // On an opaque base, so the wash looks the same whatever is behind the screen.
        ZStack {
            Rectangle()
                .fill(.background)

            LinearGradient(
                colors: [BrandColor.primary.opacity(0.28), BrandColor.secondary.opacity(0.16), .clear],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .ignoresSafeArea()
    }
}

extension View {
    public func tintedBackdrop() -> some View {
        background { TintedBackdrop() }
    }
}

#Preview("Light") {
    Text(verbatim: "Finlark").frame(maxWidth: .infinity, maxHeight: .infinity).tintedBackdrop()
}

#Preview("Dark") {
    Text(verbatim: "Finlark").frame(maxWidth: .infinity, maxHeight: .infinity).tintedBackdrop()
        .preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    Text(verbatim: "Finlark").frame(maxWidth: .infinity, maxHeight: .infinity).tintedBackdrop()
        .dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    Text(verbatim: "Finlark").frame(maxWidth: .infinity, maxHeight: .infinity).tintedBackdrop()
        .environment(\.locale, Locale(identifier: "es"))
}
