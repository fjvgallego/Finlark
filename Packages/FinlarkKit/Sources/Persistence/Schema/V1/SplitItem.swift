import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    @Model
    public final class SplitItem {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        @Attribute(.allowsCloudEncryption) public internal(set) var name = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var amountMinor: Int64 = 0
        public internal(set) var currencyCode = ""
        public internal(set) var sortIndex = 0
        // SPL-004: an item with no shares that doesn't include the user counts as the user's.
        public internal(set) var includesUser = false

        public internal(set) var transaction: Transaction?
        public internal(set) var shares: [Share]?

        init(id: UUID = UUID(), createdAt: Date, name: String, amount: Money, sortIndex: Int, includesUser: Bool)
            throws(MoneyError)
        {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.amountMinor = try amount.minorUnits()
            self.currencyCode = amount.currency.code
            self.sortIndex = sortIndex
            self.includesUser = includesUser
        }
    }
}

public typealias SplitItem = SchemaV1.SplitItem

extension SchemaV1.SplitItem {
    public var amount: Money? {
        Money(storedMinorUnits: amountMinor, currencyCode: currencyCode)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        amount != nil
    }
}
