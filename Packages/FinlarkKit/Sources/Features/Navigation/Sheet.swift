import Domain

// ADR-0008: every modal is a case.
enum Sheet {
    case add(TransactionKind)
}

extension Sheet: Hashable {}

extension Sheet: Identifiable {
    var id: Self { self }
}
