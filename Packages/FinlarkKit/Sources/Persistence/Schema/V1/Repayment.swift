import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    @Model
    public final class Repayment {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        @Attribute(.allowsCloudEncryption) public internal(set) var amountMinor: Int64 = 0
        public internal(set) var currencyCode = ""
        public internal(set) var day = 0

        public internal(set) var share: Share?

        init(id: UUID = UUID(), createdAt: Date, amount: Money, day: Day) throws(MoneyError) {
            self.id = id
            self.createdAt = createdAt
            self.amountMinor = try amount.minorUnits()
            self.currencyCode = amount.currency.code
            self.day = day.yyyymmdd
        }
    }
}

public typealias Repayment = SchemaV1.Repayment

extension SchemaV1.Repayment {
    public var amount: Money? {
        Money(storedMinorUnits: amountMinor, currencyCode: currencyCode)
    }

    public var dayValue: Day? {
        Day(yyyymmdd: day)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        amount != nil && dayValue != nil
    }
}
