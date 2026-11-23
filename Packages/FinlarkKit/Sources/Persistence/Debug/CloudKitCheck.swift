#if DEBUG
    import Domain
    import Foundation
    import SwiftData

    // ADR-0012: sample data for the checks on the CloudKit development container before the schema goes to production
    // (docs/technical/cloudkit-checks.md). Debug builds only.
    public enum CloudKitCheck {
        static let note = "CloudKit check: dinner"
        static let personNames: Set = ["CloudKit check: Ana", "CloudKit check: Ben"]
        static let itemNames: Set = ["CloudKit check: shared pizza", "CloudKit check: Ana's drink"]
        static let accountName = "CloudKit check: account"
        static let categoryName = "CloudKit check: dining"
        static let categorySeedKey = "check.category"
        static let categorySymbolName = "fork.knife"
        static let categoryColorName = "orange"

        // A €30 By item split: a €24 pizza shared by the user, Ana and Ben, and a €6 drink for Ana only. Ana owes
        // €14 and has repaid €4, Ben owes €8, and the user's share is €8.
        public static func insertSampleSplit(into context: ModelContext, now: Date) throws {
            guard let euro = Currency(code: "EUR"), let day = Day(containing: now, in: .current) else {
                throw CloudKitCheckError.sampleValuesUnavailable
            }
            let money = { (minorUnits: Int64) in Money(minorUnits: minorUnits, currency: euro) }

            let account = try Account(createdAt: now, name: accountName, startingBalance: money(100_00), seedKey: nil)
            let category = Category(
                createdAt: now,
                name: categoryName,
                kind: .expense,
                symbolName: categorySymbolName,
                colorName: categoryColorName,
                seedKey: categorySeedKey
            )
            let transaction = try Transaction(
                createdAt: now,
                kind: .expense,
                amount: money(30_00),
                day: day,
                note: note,
                split: (.byItem, money(8_00)),
                recurrence: nil
            )
            let ana = Person(createdAt: now, name: "CloudKit check: Ana")
            let ben = Person(createdAt: now, name: "CloudKit check: Ben")
            let anaShare = try Share(createdAt: now, amount: money(14_00), sortIndex: 0)
            let benShare = try Share(createdAt: now, amount: money(8_00), sortIndex: 1)
            let pizza = try SplitItem(
                createdAt: now,
                name: "CloudKit check: shared pizza",
                amount: money(24_00),
                sortIndex: 0,
                includesUser: true
            )
            let drink = try SplitItem(
                createdAt: now,
                name: "CloudKit check: Ana's drink",
                amount: money(6_00),
                sortIndex: 1,
                includesUser: false
            )
            let repayment = try Repayment(createdAt: now, amount: money(4_00), day: day)

            let models: [any PersistentModel] = [
                account, category, transaction, ana, ben, anaShare, benShare, pizza, drink, repayment,
            ]
            for model in models {
                context.insert(model)
            }
            transaction.account = account
            transaction.category = category
            anaShare.transaction = transaction
            anaShare.person = ana
            benShare.transaction = transaction
            benShare.person = ben
            pizza.transaction = transaction
            drink.transaction = transaction
            pizza.shares = [anaShare, benShare]
            drink.shares = [anaShare]
            repayment.share = anaShare
            try context.save()
        }

        // nil until the sample split has synced to this device.
        public static func summary(in context: ModelContext) throws -> CloudKitCheckSummary? {
            guard let transaction = try context.fetch(FetchDescriptor<Transaction>()).first(where: { $0.note == note })
            else {
                return nil
            }
            let shares = (transaction.shares ?? []).sorted { $0.sortIndex < $1.sortIndex }
            let items = (transaction.splitItems ?? []).sorted { $0.sortIndex < $1.sortIndex }
            let repayments = shares.flatMap { $0.repayments ?? [] }
            let people = shares.compactMap(\.person)

            let encryptedValuesMatch =
                transaction.amountMinor == 30_00 && transaction.userShareMinor == 8_00
                && shares.map(\.amountMinor) == [14_00, 8_00]
                && items.map(\.amountMinor) == [24_00, 6_00]
                && repayments.map(\.amountMinor) == [4_00]
                && Set(people.map(\.name)) == personNames
                && Set(items.map(\.name)) == itemNames
                && transaction.account?.name == accountName
                && transaction.account?.startingBalanceMinor == 100_00
                && transaction.category?.name == categoryName
                && transaction.category?.seedKey == categorySeedKey
                && transaction.category?.symbolName == categorySymbolName
                && transaction.category?.colorName == categoryColorName

            return CloudKitCheckSummary(
                shares: shares.count,
                splitItems: items.count,
                people: people.count,
                repayments: repayments.count,
                sharesPerItem: items.map { $0.shares?.count ?? 0 },
                itemsPerShare: shares.map { $0.splitItems?.count ?? 0 },
                encryptedValuesMatch: encryptedValuesMatch
            )
        }
    }
#endif
