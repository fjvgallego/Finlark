import DesignSystem
import Domain
import Persistence
import SwiftUI

// Yawl (docs/design/README.md): every step on the brand gradient, sliding in place under step dots.
struct OnboardingScreen: View {
    @State private var draft = OnboardingDraft(locale: .current)
    @State private var step = OnboardingStep.welcome
    @State private var movesForward = true
    @State private var isChoosingCurrency = false
    @State private var failure: CompleteOnboardingError?
    @FocusState private var isAmountFocused: Bool

    @Environment(\.completeOnboarding) private var completeOnboarding
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        // The ZStack is the container that slides the old page out while the new one slides in.
        ZStack {
            Group {
                switch step {
                case .welcome:
                    WelcomePage { go(to: .currency) }
                case .currency:
                    CurrencyPage(draft: draft, chooseCurrency: { isChoosingCurrency = true }) {
                        go(to: .startingBalance)
                    }
                case .startingBalance:
                    StartingBalancePage(draft: draft, isAmountFocused: $isAmountFocused, finish: finish)
                }
            }
            .id(step)
            .transition(reduceMotion ? .opacity : .push(from: movesForward ? .trailing : .leading))
        }
        .safeAreaInset(edge: .top) {
            if step != .welcome {
                TopBar(step: step) { go(to: step.previous) }
            }
        }
        .brandScreen()
        .sheet(isPresented: $isChoosingCurrency) {
            CurrencyPickerSheet(selection: draft.currency, choose: draft.choose)
        }
        .alert(
            Text("Couldn't Finish Setup", bundle: .module),
            isPresented: Binding(get: { failure != nil }, set: { if !$0 { failure = nil } }),
            presenting: failure
        ) { _ in
            Button(String(localized: "OK", bundle: .module), role: .cancel) {}
        } message: { failure in
            FailureMessage(failure: failure)
        }
    }

    private func go(to next: OnboardingStep) {
        // Leaving the page doesn't take focus from its field, so the keyboard would stay up.
        isAmountFocused = false
        movesForward = next.number > step.number
        withAnimation(.smooth(duration: 0.4)) {
            step = next
        }
    }

    private func finish() {
        guard let completeOnboarding, let startingBalance = draft.startingBalance else {
            return
        }
        do {
            try completeOnboarding(startingBalance: startingBalance, at: .now)
        } catch .alreadyCompleted {
            // Another tap already saved it, and the root screen moves on.
        } catch {
            failure = error
        }
    }
}

#if DEBUG
    #Preview("Light") {
        PreviewStore { OnboardingScreen() }
    }

    #Preview("Dark") {
        PreviewStore { OnboardingScreen() }.preferredColorScheme(.dark)
    }

    #Preview("Accessibility size") {
        PreviewStore { OnboardingScreen() }.dynamicTypeSize(.accessibility3)
    }

    #Preview("Spanish") {
        PreviewStore { OnboardingScreen() }.environment(\.locale, Locale(identifier: "es"))
    }
#endif
