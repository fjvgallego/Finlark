import SwiftUI

// The colors a user can give to something, such as a category.
public enum PaletteColor {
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

    public var color: Color {
        switch self {
        case .red: .red
        case .orange: .orange
        case .brown: .brown
        case .green: .green
        case .mint: .mint
        case .teal: .teal
        case .cyan: .cyan
        case .blue: .blue
        case .indigo: .indigo
        case .purple: .purple
        case .pink: .pink
        case .gray: .gray
        }
    }
}

extension PaletteColor: CaseIterable, Hashable, Sendable {}
