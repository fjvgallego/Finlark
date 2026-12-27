import SwiftUI

extension AppShellScreen {
    // Temporary: each tab's root until Home, History and Settings are built. The buttons let the tab bar and the
    // Add sheet be checked by hand.
    struct TabRoot: View {
        let tab: AppTab

        var body: some View {
            switch tab {
            case .home:
                PlaceholderScreen(title: Text("Home", bundle: .module), systemImage: "house") {
                    RouteButton(route: .plan) { Text("Plan", bundle: .module) }

                    AddExpenseButton()
                }
            case .history:
                PlaceholderScreen(title: Text("History", bundle: .module), systemImage: "clock.arrow.circlepath") {
                    AddExpenseButton()
                }
            case .settings:
                PlaceholderScreen(title: Text("Settings", bundle: .module), systemImage: "gearshape") {
                    RouteButton(route: .categories) { Text("Categories", bundle: .module) }

                    RouteButton(route: .recurring) { Text("Recurring", bundle: .module) }
                }
            }
        }
    }
}
