import SwiftUI

// Progress through a flow's steps, as short bars. The caller gives VoiceOver's label, such as "Step 2 of 3".
public struct StepDots: View {
    private let step: Int
    private let count: Int
    private let accessibilityLabel: Text

    public init(step: Int, count: Int, accessibilityLabel: Text) {
        self.step = step
        self.count = count
        self.accessibilityLabel = accessibilityLabel
    }

    public var body: some View {
        HStack(spacing: Spacing.small - 2) {
            ForEach(1...max(count, 1), id: \.self) { index in
                Capsule()
                    .fill(index <= step ? AnyShapeStyle(.tint) : AnyShapeStyle(.fill.secondary))
                    .frame(width: index == step ? 22 : 8, height: 8)
            }
        }
        .animation(.smooth, value: step)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
    }
}

#Preview("Light") {
    StepDots(step: 1, count: 2, accessibilityLabel: Text(verbatim: "Step 1 of 2")).brandScreen()
}

#Preview("Dark") {
    StepDots(step: 2, count: 2, accessibilityLabel: Text(verbatim: "Step 2 of 2")).brandScreen()
        .preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    StepDots(step: 1, count: 2, accessibilityLabel: Text(verbatim: "Step 1 of 2")).brandScreen()
        .dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    StepDots(step: 1, count: 2, accessibilityLabel: Text(verbatim: "Paso 1 de 2")).brandScreen()
        .environment(\.locale, Locale(identifier: "es"))
}
