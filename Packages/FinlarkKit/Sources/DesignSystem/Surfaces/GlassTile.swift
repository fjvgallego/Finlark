import SwiftUI

// A content tile on glass, for the tinted backdrop. It fills the height of its row, so tiles side by side line up.
public struct GlassTile<Content: View>: View {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .glassEffect(.regular, in: .rect(cornerRadius: CornerRadius.large))
    }
}

#Preview("Light") {
    HStack(spacing: Spacing.medium) {
        GlassTile {
            Text(verbatim: "Balance").font(.headline).padding(Spacing.large)
        }

        GlassTile {
            Text(verbatim: "Spent this month").foregroundStyle(.secondary).padding(Spacing.large)
        }
    }
    .fixedSize(horizontal: false, vertical: true)
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
}

#Preview("Dark") {
    HStack(spacing: Spacing.medium) {
        GlassTile {
            Text(verbatim: "Balance").font(.headline).padding(Spacing.large)
        }

        GlassTile {
            Text(verbatim: "Spent this month").foregroundStyle(.secondary).padding(Spacing.large)
        }
    }
    .fixedSize(horizontal: false, vertical: true)
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
    .preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    HStack(spacing: Spacing.medium) {
        GlassTile {
            Text(verbatim: "Balance").font(.headline).padding(Spacing.large)
        }

        GlassTile {
            Text(verbatim: "Spent this month").foregroundStyle(.secondary).padding(Spacing.large)
        }
    }
    .fixedSize(horizontal: false, vertical: true)
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
    .dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    HStack(spacing: Spacing.medium) {
        GlassTile {
            Text(verbatim: "Saldo").font(.headline).padding(Spacing.large)
        }

        GlassTile {
            Text(verbatim: "Gastado este mes").foregroundStyle(.secondary).padding(Spacing.large)
        }
    }
    .fixedSize(horizontal: false, vertical: true)
    .padding(Spacing.large)
    .frame(maxHeight: .infinity)
    .tintedBackdrop()
    .environment(\.locale, Locale(identifier: "es"))
}
