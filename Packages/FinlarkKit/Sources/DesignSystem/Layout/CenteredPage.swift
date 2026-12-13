import SwiftUI

// Content centered on the screen, with the page's actions pinned to the bottom. The content scrolls when it doesn't
// fit, for example at accessibility text sizes.
public struct CenteredPage<Content: View, Actions: View>: View {
    private let content: Content
    private let actions: Actions

    public init(@ViewBuilder content: () -> Content, @ViewBuilder actions: () -> Actions) {
        self.content = content()
        self.actions = actions()
    }

    public var body: some View {
        // One scroll view that centers the content while it fits. Switching between a fitted and a scrolling copy
        // (ViewThatFits) fades the content instead of sliding it when the space changes during a page transition.
        ScrollView {
            content
                .frame(maxWidth: .infinity)
                .padding(.horizontal, Spacing.huge)
                .padding(.vertical, Spacing.large)
        }
        .defaultScrollAnchor(.center, for: .alignment)
        .scrollBounceBehavior(.basedOnSize)
        .safeAreaInset(edge: .bottom) {
            actions
                .padding(.horizontal, Spacing.extraLarge)
                .padding(.bottom, Spacing.small)
        }
    }
}

#Preview("Light") {
    CenteredPage {
        Wordmark()
    } actions: {
        Button(String("Continue")) {}.buttonStyle(.glass)
    }
    .brandScreen()
}

#Preview("Dark") {
    CenteredPage {
        Wordmark()
    } actions: {
        Button(String("Continue")) {}.buttonStyle(.glass)
    }
    .brandScreen()
    .preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    CenteredPage {
        Wordmark()
    } actions: {
        Button(String("Continue")) {}.buttonStyle(.glass)
    }
    .brandScreen()
    .dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    CenteredPage {
        Wordmark()
    } actions: {
        Button(String("Continuar")) {}.buttonStyle(.glass)
    }
    .brandScreen()
    .environment(\.locale, Locale(identifier: "es"))
}
