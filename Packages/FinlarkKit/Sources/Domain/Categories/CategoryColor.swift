// The colors a category can have (CAT-001). Each one is a color of DesignSystem's palette.
public enum CategoryColor {
    case red
    case orange
    case brown
    case green
    case mint
    case teal
    case cyan
    case blue
    case indigo
    case purple
    case pink
    case gray
}

extension CategoryColor: CaseIterable, Hashable, Sendable {}
