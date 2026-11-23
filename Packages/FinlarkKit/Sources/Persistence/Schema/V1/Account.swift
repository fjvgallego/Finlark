import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    @Model
    public final class Account {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        @Attribute(.allowsCloudEncryption) public internal(set) var name = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var startingBalanceMinor: Int64 = 0
        public internal(set) var currencyCode = ""
        // ADR-0004: "account.default" for the account created at onboarding.
        @Attribute(.allowsCloudEncryption) public internal(set) var seedKey: String?

        @Relationship(deleteRule: .nullify, inverse: \Transaction.account)
        public internal(set) var transactions: [Transaction]?

        init(id: UUID = UUID(), createdAt: Date, name: String, startingBalance: Money, seedKey: String?)
            throws(MoneyError)
        {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.startingBalanceMinor = try startingBalance.minorUnits()
            self.currencyCode = startingBalance.currency.code
            self.seedKey = seedKey
        }
    }
}

public typealias Account = SchemaV1.Account

extension SchemaV1.Account {
    public var startingBalance: Money? {
        Money(storedMinorUnits: startingBalanceMinor, currencyCode: currencyCode)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        startingBalance != nil
    }
}
