import Domain

nonisolated extension RecurrenceFrequency: StoredEnumeration {
    var storedValue: String {
        switch self {
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .yearly: "yearly"
        }
    }
}
