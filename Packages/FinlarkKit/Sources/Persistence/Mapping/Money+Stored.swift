import Domain

nonisolated extension Money {
    // ADR-0014: nil when the code isn't in Domain's currency table.
    init?(storedMinorUnits: Int64, currencyCode: String) {
        guard let currency = Currency(code: currencyCode) else {
            return nil
        }
        self.init(minorUnits: storedMinorUnits, currency: currency)
    }
}
