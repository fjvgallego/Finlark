import SwiftUI

extension AppShellScreen {
    // ADR-0008: every pushed screen is built here, and the tab bar hides here, so no screen hides it on its own.
    struct RouteDestination: View {
        let route: Route

        var body: some View {
            Group {
                switch route {
                case .plan:
                    PlaceholderScreen(title: Text("Plan", bundle: .module), systemImage: "chart.xyaxis.line")
                case .categories:
                    PlaceholderScreen(title: Text("Categories", bundle: .module), systemImage: "square.grid.2x2")
                case .recurring:
                    PlaceholderScreen(title: Text("Recurring", bundle: .module), systemImage: "repeat")
                }
            }
            .toolbarVisibility(.hidden, for: .tabBar)
        }
    }
}
