import Domain

nonisolated extension TransactionKind: StoredEnumeration {
    var storedValue: String {
        switch self {
        case .expense: "expense"
        case .income: "income"
        }
    }
}
