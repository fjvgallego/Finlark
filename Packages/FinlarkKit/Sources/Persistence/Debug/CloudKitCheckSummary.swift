#if DEBUG
    // Counts and links only, so it can be logged without names or amounts.
    public struct CloudKitCheckSummary {
        public let shares: Int
        public let splitItems: Int
        public let people: Int
        public let repayments: Int
        public let sharesPerItem: [Int]
        public let itemsPerShare: [Int]
        public let encryptedValuesMatch: Bool

        // The summary when the sample split arrived whole.
        public static let expected = CloudKitCheckSummary(
            shares: 2,
            splitItems: 2,
            people: 2,
            repayments: 1,
            sharesPerItem: [2, 1],
            itemsPerShare: [2, 1],
            encryptedValuesMatch: true
        )
    }

    extension CloudKitCheckSummary: Equatable, Sendable {}
#endif
