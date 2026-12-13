// ADR-0016: an enumeration is stored as its raw value, which never changes. ADR-0016 leaves reading unknown values to
// this code: a value this version doesn't recognize, such as a case a newer version added on another device, reads as
// nil.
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
