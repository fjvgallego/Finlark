import Domain
import Foundation
import SwiftData
import os

// ONB-002, ONB-004: creates the default account and the default categories, in one save (NFR-012).
public final class CompleteOnboarding {
    private let context: ModelContext

    private static let logger = Logger(subsystem: "com.fjvgallego.Finlark.Persistence", category: "Onboarding")

    public init(context: ModelContext) {
        self.context = context
    }

    public func callAsFunction(startingBalance: Money, at date: Date) throws(CompleteOnboardingError) {
        guard try accountCount() == 0 else {
            throw .alreadyCompleted
        }
        let account = try Self.defaultAccount(startingBalance: startingBalance, at: date)
        let categories = DefaultCategory.all.map { Self.category(from: $0, at: date) }

        context.insert(account)
        for category in categories {
            context.insert(category)
        }
        do {
            try context.save()
        } catch {
            context.rollback()
            Self.logger.error("Onboarding couldn't save: \(String(describing: error), privacy: .private)")
            throw .storeFailed
        }
    }

    private func accountCount() throws(CompleteOnboardingError) -> Int {
        do {
            return try context.fetchCount(FetchDescriptor<Account>())
        } catch {
            Self.logger.error(
                "Onboarding couldn't read the accounts: \(String(describing: error), privacy: .private)"
            )
            throw .storeFailed
        }
    }

    private static func defaultAccount(startingBalance: Money, at date: Date) throws(CompleteOnboardingError)
        -> Account
    {
        do {
            return try Account(
                createdAt: date,
                seedKey: "account.default",
                name: String(localized: "Main account", bundle: .module),
                startingBalance: startingBalance
            )
        } catch .tooManyDecimalPlaces {
            throw .startingBalanceHasTooManyDecimalPlaces
        } catch {
            throw .startingBalanceOutOfRange
        }
    }

    private static func category(from defaultCategory: DefaultCategory, at date: Date) -> Category {
        Category(
            createdAt: date,
            seedKey: defaultCategory.seedKey,
            name: defaultCategory.name,
            kind: defaultCategory.kind,
            symbol: defaultCategory.symbol,
            color: defaultCategory.color
        )
    }
}
