import DesignSystem
import Domain

extension CategoryColor {
    var paletteColor: PaletteColor {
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
