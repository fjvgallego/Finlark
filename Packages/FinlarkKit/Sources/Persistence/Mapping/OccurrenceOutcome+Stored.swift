import Domain

nonisolated extension OccurrenceOutcome: StoredEnumeration {
    var storedValue: String {
        switch self {
        case .confirmed: "confirmed"
        case .skipped: "skipped"
        }
    }
}
