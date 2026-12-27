import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    @Model
    public final class Account {
        @Attribute(.allowsCloudEncryption) public internal(set) var id = UUID()
        @Attribute(.allowsCloudEncryption) public internal(set) var createdAt = Date.distantPast
        // ADR-0004: "account.default" for the account created at onboarding.
        @Attribute(.allowsCloudEncryption) public internal(set) var seedKey: String?
        @Attribute(.allowsCloudEncryption) public internal(set) var name = ""
        // ADR-0016: the home currency. Every amount is in it.
        @Attribute(.allowsCloudEncryption) public internal(set) var currencyCode = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var startingBalanceMinorUnits: Int64 = 0

        init(id: UUID = UUID(), createdAt: Date, seedKey: String?, name: String, startingBalance: Money)
            throws(MoneyError)
        {
            self.id = id
            self.createdAt = createdAt
            self.seedKey = seedKey
            self.name = name
            self.currencyCode = startingBalance.currency.code
            self.startingBalanceMinorUnits = try startingBalance.minorUnits()
        }
    }
}

public typealias Account = SchemaV1.Account

extension SchemaV1.Account {
    // nil when the currency code isn't in Domain's table, for example before it has synced.
    public var startingBalance: Money? {
        Money(storedMinorUnits: startingBalanceMinorUnits, currencyCode: currencyCode)
    }
}
