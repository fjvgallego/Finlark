import SwiftData
import Testing

@testable import Persistence

struct SchemaV1Tests {
    let schema = Schema(versionedSchema: SchemaV1.self)

    @Test("ADR-0012: nesting the models in SchemaV1 keeps their entity names")
    func entityNames() {
        #expect(
            Set(schema.entities.map(\.name)) == [
                "Account", "Category", "Transaction", "Share", "SplitItem", "Repayment", "Person", "RecurringTemplate",
                "TemplateRevision", "OccurrenceRecord", "PlannedAmount",
            ]
        )
    }

    @Test("ADR-0012: names, notes, amounts, seed keys, and a category's icon and color are encrypted in iCloud")
    func encryptedAttributes() {
        let encrypted = Set(
            schema.entities.flatMap { entity in
                entity.attributes
                    .filter { $0.options.contains(.allowsCloudEncryption) }
                    .map { "\(entity.name).\($0.name)" }
            }
        )

        #expect(
            encrypted == [
                "Account.name", "Account.startingBalanceMinor", "Account.seedKey",
                "Category.name", "Category.symbolName", "Category.colorName", "Category.seedKey",
                "Transaction.amountMinor", "Transaction.note", "Transaction.userShareMinor",
                "Share.amountMinor",
                "SplitItem.name", "SplitItem.amountMinor",
                "Repayment.amountMinor",
                "Person.name",
                "TemplateRevision.amountMinor", "TemplateRevision.note",
                "PlannedAmount.amountMinor",
            ]
        )
    }

    @Test("C-3: no attribute is unique")
    func noUniqueAttributes() {
        #expect(schema.entities.flatMap(\.attributes).allSatisfy { !$0.isUnique })
    }

    @Test("C-3: every attribute is optional or has a default")
    func attributesAreOptionalOrDefaulted() {
        let missing = schema.entities.flatMap { entity in
            entity.attributes.filter { !$0.isOptional && $0.defaultValue == nil }.map { "\(entity.name).\($0.name)" }
        }

        #expect(missing.isEmpty)
    }

    @Test("C-3: every relationship is optional")
    func relationshipsAreOptional() {
        #expect(schema.entities.flatMap(\.relationships).allSatisfy { $0.isOptional })
    }

    @Test("ADR-0012: every relationship has an inverse")
    func relationshipsHaveInverses() {
        #expect(schema.entities.flatMap(\.relationships).allSatisfy { $0.inverseName != nil })
    }

    @Test("ADR-0012: no relationship denies a delete")
    func noRelationshipDeniesDelete() {
        #expect(schema.entities.flatMap(\.relationships).allSatisfy { $0.deleteRule != .deny })
    }
}
