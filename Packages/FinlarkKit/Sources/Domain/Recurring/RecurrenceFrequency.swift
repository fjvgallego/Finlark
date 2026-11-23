public enum RecurrenceFrequency {
    case weekly
    case monthly
    case yearly
}

extension RecurrenceFrequency: CaseIterable, Hashable, Sendable {}
