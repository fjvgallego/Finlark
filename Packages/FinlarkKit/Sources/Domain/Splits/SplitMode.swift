public enum SplitMode {
    case equal
    case exactAmounts
    case byItem
}

extension SplitMode: CaseIterable, Hashable, Sendable {}
