enum OnboardingStep {
    case welcome
    case currency
    case startingBalance

    // The steps the dots count. The welcome page has no dots.
    static let countedSteps = 2

    var number: Int {
        switch self {
        case .welcome: 0
        case .currency: 1
        case .startingBalance: 2
        }
    }

    var previous: OnboardingStep {
        switch self {
        case .welcome, .currency: .welcome
        case .startingBalance: .currency
        }
    }
}

extension OnboardingStep: Hashable {}
