import Persistence
import SwiftUI

// The app target creates the use cases and puts them here (architecture.md, Writing).
extension EnvironmentValues {
    @Entry public var completeOnboarding: CompleteOnboarding?
}
