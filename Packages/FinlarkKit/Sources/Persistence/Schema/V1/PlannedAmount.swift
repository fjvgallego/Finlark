import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    // A-08: a category's planned amount from fromMonth on.
    @Model
    public final class PlannedAmount {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        public internal(set) var fromMonth = 0
        // nil when the plan for the category was cleared.
        @Attribute(.allowsCloudEncryption) public internal(set) var amountMinor: Int64?
        public internal(set) var currencyCode = ""

        public internal(set) var category: Category?

        // A cleared plan has no amount, but keeps the currency code (ADR-0012).
        init(id: UUID = UUID(), createdAt: Date, fromMonth: Period, amount: Money?, currency: Currency)
            throws(MoneyError)
        {
            if let amount, amount.currency != currency {
                throw .currencyMismatch
            }
            self.id = id
            self.createdAt = createdAt
            self.fromMonth = fromMonth.yyyymm
            self.amountMinor = try amount?.minorUnits()
            self.currencyCode = currency.code
        }
    }
}

public typealias PlannedAmount = SchemaV1.PlannedAmount

extension SchemaV1.PlannedAmount {
    public var fromMonthValue: Period? {
        Period(yyyymm: fromMonth)
    }

    // nil when the plan for the category was cleared, or when its currency can't be read: check isReadable first.
    public var amount: Money? {
        guard let amountMinor else {
            return nil
        }
        return Money(storedMinorUnits: amountMinor, currencyCode: currencyCode)
    }

    // ADR-0016: false when a value calculations need can't be read. The record and the records under it are left out.
    public var isReadable: Bool {
        fromMonthValue != nil && Currency(code: currencyCode) != nil
    }
}
