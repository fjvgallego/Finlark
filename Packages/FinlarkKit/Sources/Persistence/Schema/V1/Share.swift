import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    // ADR-0012: what one person owes on a split. The user's own share is on the transaction.
    @Model
    public final class Share {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        @Attribute(.allowsCloudEncryption) public internal(set) var amountMinor: Int64 = 0
        public internal(set) var currencyCode = ""
        // ADR-0012: the order people were added to the split.
        public internal(set) var sortIndex = 0

        public internal(set) var transaction: Transaction?
        public internal(set) var person: Person?
        // A-06: deleting the split deletes its repayments.
        @Relationship(deleteRule: .cascade, inverse: \Repayment.share)
        public internal(set) var repayments: [Repayment]?
        @Relationship(deleteRule: .nullify, inverse: \SplitItem.shares)
        public internal(set) var splitItems: [SplitItem]?

        init(id: UUID = UUID(), createdAt: Date, amount: Money, sortIndex: Int) throws(MoneyError) {
            self.id = id
            self.createdAt = createdAt
            self.amountMinor = try amount.minorUnits()
            self.currencyCode = amount.currency.code
            self.sortIndex = sortIndex
        }
    }
}

public typealias Share = SchemaV1.Share

extension SchemaV1.Share {
    public var amount: Money? {
        Money(storedMinorUnits: amountMinor, currencyCode: currencyCode)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        amount != nil
    }
}
