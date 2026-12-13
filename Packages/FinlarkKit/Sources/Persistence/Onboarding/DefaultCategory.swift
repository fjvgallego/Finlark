import Domain
import Foundation

// ONB-004: the categories onboarding creates (requirements Appendix A, icons and colors in docs/design/README.md).
struct DefaultCategory {
    let seedKey: String
    let name: String
    let kind: TransactionKind
    let symbol: String
    let color: CategoryColor
}

extension DefaultCategory {
    // Names are in the app language when onboarding runs. The seed key doesn't depend on it (ADR-0004).
    static var all: [DefaultCategory] {
        [
            expense("groceries", String(localized: "Groceries", bundle: .module), "cart.fill", .green),
            expense("dining", String(localized: "Dining", bundle: .module), "fork.knife", .orange),
            expense("transport", String(localized: "Transport", bundle: .module), "tram.fill", .blue),
            expense("fuel", String(localized: "Fuel", bundle: .module), "fuelpump.fill", .brown),
            expense("housing", String(localized: "Housing", bundle: .module), "house.fill", .indigo),
            expense("bills", String(localized: "Bills & Utilities", bundle: .module), "bolt.fill", .teal),
            expense("health", String(localized: "Health", bundle: .module), "heart.fill", .pink),
            expense("shopping", String(localized: "Shopping", bundle: .module), "bag.fill", .mint),
            expense("leisure", String(localized: "Leisure", bundle: .module), "theatermasks.fill", .purple),
            expense("subscriptions", String(localized: "Subscriptions", bundle: .module), "tv.fill", .red),
            expense("travel", String(localized: "Travel", bundle: .module), "airplane", .cyan),
            expense("other", String(localized: "Other", bundle: .module), "square.grid.2x2.fill", .gray),
            income("salary", String(localized: "Salary", bundle: .module), "banknote.fill", .mint),
            income("refunds", String(localized: "Refunds", bundle: .module), "arrow.uturn.backward", .blue),
            income("gifts", String(localized: "Gifts", bundle: .module), "gift.fill", .pink),
            income("other", String(localized: "Other income", bundle: .module), "plus.square.fill", .gray),
        ]
    }

    private static func expense(_ key: String, _ name: String, _ symbol: String, _ color: CategoryColor)
        -> DefaultCategory
    {
        DefaultCategory(seedKey: "category.expense.\(key)", name: name, kind: .expense, symbol: symbol, color: color)
    }

    private static func income(_ key: String, _ name: String, _ symbol: String, _ color: CategoryColor)
        -> DefaultCategory
    {
        DefaultCategory(seedKey: "category.income.\(key)", name: name, kind: .income, symbol: symbol, color: color)
    }
}
