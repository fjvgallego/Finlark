public enum CompleteOnboardingError {
    // An account already exists, for example after a second tap on Done.
    case alreadyCompleted
    case startingBalanceOutOfRange
    case startingBalanceHasTooManyDecimalPlaces
    case storeFailed
}

nonisolated extension CompleteOnboardingError: Error, Equatable {}
