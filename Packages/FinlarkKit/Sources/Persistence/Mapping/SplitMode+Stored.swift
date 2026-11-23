import Domain

nonisolated extension SplitMode: StoredEnumeration {
    var storedValue: String {
        switch self {
        case .equal: "equal"
        case .exactAmounts: "exactAmounts"
        case .byItem: "byItem"
        }
    }
}
