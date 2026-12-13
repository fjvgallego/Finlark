import Domain

nonisolated extension CategoryColor: StoredEnumeration {
    var storedValue: String {
        switch self {
        case .red: "red"
        case .orange: "orange"
        case .brown: "brown"
        case .green: "green"
        case .mint: "mint"
        case .teal: "teal"
        case .cyan: "cyan"
        case .blue: "blue"
        case .indigo: "indigo"
        case .purple: "purple"
        case .pink: "pink"
        case .gray: "gray"
        }
    }
}
