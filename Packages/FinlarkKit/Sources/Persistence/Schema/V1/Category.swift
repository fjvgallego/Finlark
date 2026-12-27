import Domain
import Foundation
import SwiftData

extension SchemaV1 {
    @Model
    public final class Category {
        @Attribute(.allowsCloudEncryption) public internal(set) var id = UUID()
        @Attribute(.allowsCloudEncryption) public internal(set) var createdAt = Date.distantPast
        // ADR-0004: for example "category.expense.groceries". nil for a category the user creates.
        @Attribute(.allowsCloudEncryption) public internal(set) var seedKey: String?
        @Attribute(.allowsCloudEncryption) public internal(set) var name = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var kind = ""
        // An SF Symbol name.
        @Attribute(.allowsCloudEncryption) public internal(set) var symbol = ""
        @Attribute(.allowsCloudEncryption) public internal(set) var color = ""

        init(
            id: UUID = UUID(),
            createdAt: Date,
            seedKey: String?,
            name: String,
            kind: TransactionKind,
            symbol: String,
            color: CategoryColor
        ) {
            self.id = id
            self.createdAt = createdAt
            self.seedKey = seedKey
            self.name = name
            self.kind = kind.storedValue
            self.symbol = symbol
            self.color = color.storedValue
        }
    }
}

public typealias Category = SchemaV1.Category

extension SchemaV1.Category {
    // nil when the stored value isn't one this version knows.
    public var kindValue: TransactionKind? {
        TransactionKind(storedValue: kind)
    }

    public var colorValue: CategoryColor? {
        CategoryColor(storedValue: color)
    }
}
