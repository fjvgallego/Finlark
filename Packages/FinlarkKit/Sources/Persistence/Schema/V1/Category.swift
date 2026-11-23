import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    @Model
    public final class Category {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        @Attribute(.allowsCloudEncryption) public internal(set) var name = ""
        public internal(set) var kind = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var symbolName = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var colorName = ""
        public internal(set) var isArchived = false
        // ADR-0004: for example "category.expense.groceries".
        @Attribute(.allowsCloudEncryption) public internal(set) var seedKey: String?

        @Relationship(deleteRule: .nullify, inverse: \Transaction.category)
        public internal(set) var transactions: [Transaction]?
        @Relationship(deleteRule: .nullify, inverse: \TemplateRevision.category)
        public internal(set) var templateRevisions: [TemplateRevision]?
        @Relationship(deleteRule: .nullify, inverse: \PlannedAmount.category)
        public internal(set) var plannedAmounts: [PlannedAmount]?

        init(
            id: UUID = UUID(),
            createdAt: Date,
            name: String,
            kind: TransactionKind,
            symbolName: String,
            colorName: String,
            seedKey: String?
        ) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.kind = kind.storedValue
            self.symbolName = symbolName
            self.colorName = colorName
            self.seedKey = seedKey
        }
    }
}

public typealias Category = SchemaV1.Category

extension SchemaV1.Category {
    // nil when the kind is unknown. ADR-0016: the category's transactions still count.
    public var kindValue: TransactionKind? {
        TransactionKind(storedValue: kind)
    }
}
