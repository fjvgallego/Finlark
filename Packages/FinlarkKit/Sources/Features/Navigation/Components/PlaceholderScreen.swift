import SwiftUI

// Temporary: stands in for a screen until its slice builds it.
struct PlaceholderScreen<Actions: View>: View {
    let title: Text
    let systemImage: String
    @ViewBuilder let actions: Actions

    var body: some View {
        ContentUnavailableView {
            Label {
                title
            } icon: {
                Image(systemName: systemImage)
            }
        } description: {
            Text("This screen is coming soon.", bundle: .module)
        } actions: {
            actions
        }
        .navigationTitle(title)
    }
}

extension PlaceholderScreen where Actions == EmptyView {
    init(title: Text, systemImage: String) {
        self.init(title: title, systemImage: systemImage) { EmptyView() }
    }
}

#if DEBUG
    #Preview("Light") {
        NavigationStack { PlaceholderScreen(title: Text("Plan", bundle: .module), systemImage: "chart.xyaxis.line") }
    }

    #Preview("Dark") {
        NavigationStack { PlaceholderScreen(title: Text("Plan", bundle: .module), systemImage: "chart.xyaxis.line") }
            .preferredColorScheme(.dark)
    }

    #Preview("Accessibility size") {
        NavigationStack { PlaceholderScreen(title: Text("Plan", bundle: .module), systemImage: "chart.xyaxis.line") }
            .dynamicTypeSize(.accessibility3)
    }

    #Preview("Spanish") {
        NavigationStack { PlaceholderScreen(title: Text("Plan", bundle: .module), systemImage: "chart.xyaxis.line") }
            .environment(\.locale, Locale(identifier: "es"))
    }
#endif
