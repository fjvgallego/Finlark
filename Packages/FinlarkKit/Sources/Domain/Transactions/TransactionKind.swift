// The kind of a transaction, and of the transactions a category or recurring template is for.
public enum TransactionKind {
    case expense
    case income
}

extension TransactionKind: CaseIterable, Hashable, Sendable {}
