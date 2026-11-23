public enum OccurrenceOutcome {
    case confirmed
    case skipped
}

extension OccurrenceOutcome: CaseIterable, Hashable, Sendable {}
