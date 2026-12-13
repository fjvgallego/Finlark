import SwiftUI

extension OnboardingScreen {
    struct BackButton: View {
        let action: () -> Void

        var body: some View {
            Button(action: action) {
                Label {
                    Text("Back", bundle: .module)
                } icon: {
                    Image(systemName: "chevron.left")
                }
            }
            .labelStyle(.iconOnly)
            .buttonStyle(.glass)
            .buttonBorderShape(.circle)
            .controlSize(.large)
        }
    }
}
