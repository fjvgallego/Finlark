import Persistence
import SwiftUI

extension OnboardingScreen {
    struct FailureMessage: View {
        let failure: CompleteOnboardingError

        var body: some View {
            switch failure {
            case .alreadyCompleted, .storeFailed:
                Text("Finlark couldn't save your setup. Try again.", bundle: .module)
            case .startingBalanceOutOfRange:
                Text("The starting balance is too large.", bundle: .module)
            case .startingBalanceHasTooManyDecimalPlaces:
                Text("The starting balance has more decimal places than the currency allows.", bundle: .module)
            }
        }
    }
}
