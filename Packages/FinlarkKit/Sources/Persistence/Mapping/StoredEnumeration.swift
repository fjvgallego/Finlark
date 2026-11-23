// ADR-0012: an enumeration is stored as its raw value, which never changes. ADR-0016: a value this version doesn't
// recognize reads as nil.
nonisolated protocol StoredEnumeration: CaseIterable {
    var storedValue: String { get }
}

nonisolated extension StoredEnumeration {
    init?(storedValue: String) {
        guard let value = Self.allCases.first(where: { $0.storedValue == storedValue }) else {
            return nil
        }
        self = value
    }
}
