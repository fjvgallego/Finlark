import DesignSystem
import SwiftUI

extension OnboardingScreen {
    struct TopBar: View {
        let step: OnboardingStep
        let back: () -> Void

        var body: some View {
            HStack {
                BackButton(action: back)

                Spacer()

                StepDots(
                    step: step.number,
                    count: OnboardingStep.countedSteps,
                    accessibilityLabel: Text("Step \(step.number) of \(OnboardingStep.countedSteps)", bundle: .module)
                )

                Spacer()

                // Balances the back button at every text size, so the dots stay centered.
                BackButton {}
                    .hidden()
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Spacing.large)
        }
    }
}
